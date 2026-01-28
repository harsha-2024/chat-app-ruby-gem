# frozen_string_literal: true

module OrionChat
  module Utils
    module Text
      def self.sanitize(str)
        (str || '').to_s.strip
      end
      def self.mentions(str)
        (str || '').scan(/@([A-Za-z0-9_]+)/).flatten
      end
    end
  end
end
