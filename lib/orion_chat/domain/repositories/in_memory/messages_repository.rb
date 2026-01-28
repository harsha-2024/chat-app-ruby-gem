# frozen_string_literal: true

module OrionChat
  module Domain
    module Repositories
      module InMemory
        class MessagesRepository
          def initialize; @by_id = {}; @by_channel = Hash.new { |h,k| h[k] = [] }; end
          def create(m); @by_id[m.id] = m; @by_channel[m.channel_id] << m; end
          def update(m); @by_id[m.id] = m; end
          def find(id); @by_id[id]; end
          def for_channel(channel_id); (@by_channel[channel_id] || []).sort_by(&:created_at); end
        end
      end
    end
  end
end
