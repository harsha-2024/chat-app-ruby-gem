# frozen_string_literal: true

module OrionChat
  module Domain
    module Repositories
      module InMemory
        class MembershipsRepository
          def initialize; @rows = []; end
          def add(m); @rows << m; end
          def remove(channel_id:, user_id:); @rows.reject! { |r| r.channel_id == channel_id && r.user_id == user_id }; end
          def for_user(user_id); @rows.select { |r| r.user_id == user_id }; end
          def for_channel(channel_id); @rows.select { |r| r.channel_id == channel_id }; end
        end
      end
    end
  end
end
