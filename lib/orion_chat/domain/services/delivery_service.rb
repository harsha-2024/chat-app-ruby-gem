# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class DeliveryService
        def initialize(deliveries_repo:, bus:, logger: OrionChat.logger)
          @deliveries = deliveries_repo
          @bus = bus
          @logger = logger
        end
        def mark_delivered(message_id:, user_id:)
          rec = Entities::DeliveryReceipt.new(message_id: message_id, user_id: user_id, status: :delivered)
          @deliveries.add(rec)
          @bus.publish("message:#{message_id}", { type: 'message.delivered', message_id: message_id, user_id: user_id, at: rec.timestamp })
          rec
        end
        def mark_read(message_id:, user_id:)
          rec = Entities::DeliveryReceipt.new(message_id: message_id, user_id: user_id, status: :read)
          @deliveries.add(rec)
          @bus.publish("message:#{message_id}", { type: 'message.read', message_id: message_id, user_id: user_id, at: rec.timestamp })
          rec
        end
        def unread_count(channel_id:, user_id:, messages_repo:)
          msgs = messages_repo.for_channel(channel_id)
          msgs.count do |m|
            status = @deliveries.latest_status(message_id: m.id, user_id: user_id)
            status.nil? || status.status != :read
          end
        end
      end
    end
  end
end
