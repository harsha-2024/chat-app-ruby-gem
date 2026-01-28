# frozen_string_literal: true

module OrionChat
  module Adapters
    module Moderation
      class SimpleListAdapter < Adapter
        def initialize(words: [])
          @words = words.map { |w| Regexp.new(Regexp.escape(w), Regexp::IGNORECASE) }
        end
        def clean(text)
          t = text.dup
          @words.each { |rx| t.gsub!(rx, '***') }
          t
        end
      end
    end
  end
end
