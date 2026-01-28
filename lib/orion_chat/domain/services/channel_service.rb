# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class ChannelService
        def initialize(channels_repo:, memberships_repo:, logger: OrionChat.logger)
          @channels = channels_repo
          @members = memberships_repo
          @logger = logger
        end
        def create_group(name:, created_by:, topic: nil)
          ch = Entities::Channel.new(id: Utils::UUID.v4, kind: :group, name: name, topic: topic, created_by: created_by)
          @channels.create(ch)
          @members.add(Entities::Membership.new(channel_id: ch.id, user_id: created_by, role: 'owner'))
          @logger.info("channel: created #{ch.name}")
          ch
        end
        def create_direct(user_a:, user_b:)
          ch = Entities::Channel.new(id: Utils::UUID.v4, kind: :direct, name: "dm-#{user_a}-#{user_b}")
          @channels.create(ch)
          @members.add(Entities::Membership.new(channel_id: ch.id, user_id: user_a))
          @members.add(Entities::Membership.new(channel_id: ch.id, user_id: user_b))
          ch
        end
        def invite(channel_id:, user_id:)
          @members.add(Entities::Membership.new(channel_id: channel_id, user_id: user_id))
        end
        def kick(channel_id:, user_id:)
          @members.remove(channel_id: channel_id, user_id: user_id)
        end
        def list_for_user(user_id:)
          @members.for_user(user_id).map { |m| @channels.find(m.channel_id) }
        end
        def members(channel_id:)
          @members.for_channel(channel_id)
        end
      end
    end
  end
end
