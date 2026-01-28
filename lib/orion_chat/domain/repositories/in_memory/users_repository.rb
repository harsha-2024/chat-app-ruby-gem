# frozen_string_literal: true

module OrionChat
  module Domain
    module Repositories
      module InMemory
        class UsersRepository
          def initialize; @by_id = {}; @by_username = {}; end
          def upsert(user); @by_id[user.id] = user; @by_username[user.username] = user; end
          def find(id); @by_id[id]; end
          def find_by_username(username); @by_username[username]; end
          def all; @by_id.values; end
        end
      end
    end
  end
end
