# frozen_string_literal: true

module OrionChat
  module Domain
    module Repositories
      module InMemory
        class AttachmentsRepository
          def initialize; @by_id = {}; end
          def create(a); @by_id[a.id] = a; end
          def find(id); @by_id[id]; end
          def all; @by_id.values; end
        end
      end
    end
  end
end
