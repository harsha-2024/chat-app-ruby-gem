# frozen_string_literal: true

module OrionChat
  module Adapters
    module Storage
      class Adapter
        def upload(io:, filename:, content_type:)
          raise NotImplementedError
        end
      end
    end
  end
end
