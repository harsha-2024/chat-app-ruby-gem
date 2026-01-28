# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class NotificationService
        def initialize(adapter: OrionChat.configuration.notifications_adapter)
          @adapter = adapter
        end
        def notify_mention(user_id:, channel_id:, message_id:, from_username:)
          @adapter.notify(user_id: user_id, title: "You were mentioned", body: "@#{from_username} mentioned you", data: { channel_id: channel_id, message_id: message_id })
        end
        def notify_dm(user_id:, channel_id:, message_id:, from_username:)
          @adapter.notify(user_id: user_id, title: "New direct message", body: "DM from @#{from_username}", data: { channel_id: channel_id, message_id: message_id })
        end
      end
    end
  end
end
