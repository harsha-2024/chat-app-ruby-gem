# frozen_string_literal: true

module OrionChat
  module Domain
    module Repositories
      module InMemory
        class ReactionsRepository
          def initialize; @rows = []; end
          def add(r); @rows << r; end
          def remove(message_id:, user_id:, emoji:); @rows.reject! { |x| x.message_id == message_id && x.user_id == user_id && x.emoji == emoji }; end
          def list(message_id:); @rows.select { |x| x.message_id == message_id }; end
        end
      end
    end
  end
end
