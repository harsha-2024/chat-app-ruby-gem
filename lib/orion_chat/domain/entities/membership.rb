# frozen_string_literal: true

module OrionChat
  module Domain
    module Entities
      class Membership
        attr_accessor :channel_id, :user_id, :role, :joined_at
        def initialize(channel_id:, user_id:, role: 'member', joined_at: Time.now)
          @channel_id = channel_id
          @user_id = user_id
          @role = role # member, admin, owner
          @joined_at = joined_at
        end
      end
    end
  end
end
