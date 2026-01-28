# frozen_string_literal: true

module OrionChat
  module Domain
    module Repositories
      module InMemory
        class ChannelsRepository
          def initialize; @by_id = {}; end
          def create(ch); @by_id[ch.id] = ch; end
          def update(ch); @by_id[ch.id] = ch; end
          def find(id); @by_id[id]; end
          def all; @by_id.values; end
        end
      end
    end
  end
end
