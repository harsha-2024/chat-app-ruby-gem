# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class TypingService
        def initialize(bus:, logger: OrionChat.logger)
          @bus = bus
          @logger = logger
        end
        def start(channel_id:, user_id:)
          @bus.publish("channel:#{channel_id}", { type: 'typing.started', channel_id: channel_id, user_id: user_id, at: Time.now })
        end
        def stop(channel_id:, user_id:)
          @bus.publish("channel:#{channel_id}", { type: 'typing.stopped', channel_id: channel_id, user_id: user_id, at: Time.now })
        end
      end
    end
  end
end
