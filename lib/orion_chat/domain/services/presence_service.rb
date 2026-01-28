# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class PresenceService
        def initialize(users_repo:, bus:, logger: OrionChat.logger)
          @users = users_repo
          @bus = bus
          @logger = logger
        end
        def set_presence(user_id:, status: :online)
          u = @users.find(user_id) or raise OrionChat::NotFound, 'user not found'
          u.status = status
          u.last_seen_at = OrionChat::Utils::Clock.now
          @users.upsert(u)
          @bus.publish("presence:#{user_id}", { type: 'presence.updated', user_id: user_id, status: status, at: u.last_seen_at })
          u
        end
      end
    end
  end
end
