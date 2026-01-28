# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class MessageService
        def initialize(messages_repo:, reactions_repo:, attachments_repo:, users_repo:, memberships_repo:, bus:, moderation_svc:, search_svc:, notifications_svc:, storage_adapter:, logger: OrionChat.logger)
          @messages = messages_repo
          @reactions = reactions_repo
          @attachments = attachments_repo
          @users = users_repo
          @members = memberships_repo
          @bus = bus
          @mod = moderation_svc
          @search = search_svc
          @notify = notifications_svc
          @storage = storage_adapter
          @logger = logger
        end

        def send_text(channel_id:, sender_id:, content:, parent_id: nil)
          ensure_membership!(channel_id, sender_id)
          sender = @users.find(sender_id)
          body = @mod.clean(OrionChat::Utils::Text.sanitize(content))
          msg = Entities::Message.new(id: Utils::UUID.v4, channel_id: channel_id, sender_id: sender_id, kind: :text, content: body, parent_id: parent_id)
          @messages.create(msg)
          @search.index_message(msg)
          publish_event(channel_id, { type: 'message.created', message: serialize_message(msg) })
          # Mentions -> notifications
          OrionChat::Utils::Text.mentions(body).each do |uname|
            u = @users.find_by_username(uname)
            @notify.notify_mention(user_id: u.id, channel_id: channel_id, message_id: msg.id, from_username: sender.username) if u
          end
          # For DM notify the other member
          # (best effort; for demo: if channel is direct, notify non-sender)
          ch_members = @members.for_channel(channel_id).map(&:user_id)
          if ch_members.size == 2
            other = (ch_members - [sender_id]).first
            @notify.notify_dm(user_id: other, channel_id: channel_id, message_id: msg.id, from_username: sender.username)
          end
          msg
        end

        def upload_and_attach(channel_id:, sender_id:, io:, filename:, content_type:)
          ensure_membership!(channel_id, sender_id)
          data = @storage.upload(io: io, filename: filename, content_type: content_type)
          att = Entities::Attachment.new(id: data[:id], filename: data[:filename], content_type: data[:content_type], size_bytes: data[:size_bytes], url: data[:url], uploader_id: sender_id)
          @attachments.create(att)
          msg = Entities::Message.new(id: Utils::UUID.v4, channel_id: channel_id, sender_id: sender_id, kind: :file, content: data[:filename], attachments: [att.id])
          @messages.create(msg)
          @search.index_message(msg)
          publish_event(channel_id, { type: 'message.created', message: serialize_message(msg) })
          msg
        end

        def edit_message(message_id:, editor_id:, new_content:)
          msg = @messages.find(message_id) or raise OrionChat::NotFound, 'message not found'
          ensure_membership!(msg.channel_id, editor_id)
          msg.content = @mod.clean(OrionChat::Utils::Text.sanitize(new_content))
          msg.edited_at = Time.now
          @messages.update(msg)
          @search.index_message(msg)
          publish_event(msg.channel_id, { type: 'message.edited', message: serialize_message(msg) })
          msg
        end

        def delete_message(message_id:, actor_id:)
          msg = @messages.find(message_id) or raise OrionChat::NotFound, 'message not found'
          ensure_membership!(msg.channel_id, actor_id)
          msg.deleted = true
          @messages.update(msg)
          publish_event(msg.channel_id, { type: 'message.deleted', message_id: msg.id })
          msg
        end

        def react(message_id:, user_id:, emoji:)
          msg = @messages.find(message_id) or raise OrionChat::NotFound, 'message not found'
          ensure_membership!(msg.channel_id, user_id)
          r = Entities::Reaction.new(message_id: message_id, user_id: user_id, emoji: emoji)
          @reactions.add(r)
          publish_event(msg.channel_id, { type: 'reaction.added', message_id: message_id, user_id: user_id, emoji: emoji })
          r
        end

        def unreact(message_id:, user_id:, emoji:)
          msg = @messages.find(message_id) or raise OrionChat::NotFound, 'message not found'
          ensure_membership!(msg.channel_id, user_id)
          @reactions.remove(message_id: message_id, user_id: user_id, emoji: emoji)
          publish_event(msg.channel_id, { type: 'reaction.removed', message_id: message_id, user_id: user_id, emoji: emoji })
          true
        end

        def thread(parent_message_id:)
          parent = @messages.find(parent_message_id) or raise OrionChat::NotFound, 'message not found'
          @messages.for_channel(parent.channel_id).select { |m| m.parent_id == parent_message_id }
        end

        def history(channel_id:, since: nil)
          list = @messages.for_channel(channel_id)
          since ? list.select { |m| m.created_at > since } : list
        end

        private
        def ensure_membership!(channel_id, user_id)
          ok = @members.for_channel(channel_id).any? { |m| m.user_id == user_id }
          raise OrionChat::PermissionDenied, 'not a member' unless ok
        end
        def publish_event(channel_id, event)
          @bus.publish("channel:#{channel_id}", event)
        end
        def serialize_message(m)
          { id: m.id, channel_id: m.channel_id, sender_id: m.sender_id, kind: m.kind, content: m.content, parent_id: m.parent_id, attachments: m.attachments, deleted: m.deleted, edited_at: m.edited_at, created_at: m.created_at }
        end
      end
    end
  end
end
