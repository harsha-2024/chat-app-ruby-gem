# frozen_string_literal: true

module OrionChat
  module Adapters
    module Transport
      class Adapter
        def publish(topic:, event:); raise NotImplementedError; end
        def subscribe(topic:, &block); raise NotImplementedError; end
      end
    end
  end
end
