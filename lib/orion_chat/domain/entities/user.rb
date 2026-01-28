# frozen_string_literal: true

module OrionChat
  module Domain
    module Entities
      class User
        attr_accessor :id, :username, :display_name, :status, :last_seen_at, :banned
        def initialize(id:, username:, display_name: nil, status: :offline, last_seen_at: nil, banned: false)
          @id = id
          @username = username
          @display_name = display_name || username
          @status = status
          @last_seen_at = last_seen_at
          @banned = banned
        end
      end
    end
  end
end
