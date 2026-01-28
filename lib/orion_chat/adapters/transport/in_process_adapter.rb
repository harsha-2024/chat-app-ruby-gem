# frozen_string_literal: true

module OrionChat
  module Adapters
    module Transport
      class InProcessAdapter < Adapter
        def initialize
          @subs = Hash.new { |h,k| h[k] = [] }
        end
        def publish(topic:, event:)
          (@subs[topic] || []).each { |blk| blk.call(event) }
          true
        end
        def subscribe(topic:, &block)
          @subs[topic] << block
          { topic: topic, id: OrionChat::Utils::UUID.v4 }
        end
      end
    end
  end
end
