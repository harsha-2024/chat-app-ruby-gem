# frozen_string_literal: true

module OrionChat
  module Adapters
    module Moderation
      class Adapter
        def clean(text); raise NotImplementedError; end
      end
    end
  end
end
