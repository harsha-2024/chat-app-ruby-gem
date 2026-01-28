# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class SearchService
        def initialize
          @docs = []
        end
        def index_message(msg)
          @docs.reject! { |d| d[:id] == msg.id }
          @docs << { id: msg.id, channel_id: msg.channel_id, body: msg.content.to_s.downcase }
        end
        def query(channel_id:, q:)
          qq = q.to_s.downcase
          @docs.select { |d| d[:channel_id] == channel_id && d[:body].include?(qq) }
        end
      end
    end
  end
end
