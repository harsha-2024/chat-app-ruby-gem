# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class ModerationService
        def initialize(adapter: OrionChat.configuration.moderation_adapter)
          @adapter = adapter
        end
        def clean(text)
          @adapter.clean(text)
        end
      end
    end
  end
end
