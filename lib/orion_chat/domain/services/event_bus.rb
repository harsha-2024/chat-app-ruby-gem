# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class EventBus
        def initialize(adapter: OrionChat.configuration.transport_adapter)
          @adapter = adapter
        end
        def publish(topic, event)
          @adapter.publish(topic: topic, event: event)
        end
        def subscribe(topic, &block)
          @adapter.subscribe(topic: topic, &block)
        end
      end
    end
  end
end
