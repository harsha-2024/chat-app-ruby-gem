# frozen_string_literal: true

module OrionChat
  module Domain
    module Repositories
      module InMemory
        class DeliveriesRepository
          def initialize; @rows = []; end
          def add(r); @rows << r; end
          def latest_status(message_id:, user_id:)
            @rows.select { |x| x.message_id == message_id && x.user_id == user_id }.max_by(&:timestamp)
          end
          def for_message(message_id:)
            @rows.select { |x| x.message_id == message_id }
          end
        end
      end
    end
  end
end
