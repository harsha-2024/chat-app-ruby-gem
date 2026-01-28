# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class UserService
        def initialize(users_repo:, logger: OrionChat.logger)
          @users = users_repo
          @logger = logger
        end
        def register(username:, display_name: nil)
          u = Entities::User.new(id: Utils::UUID.v4, username: username, display_name: display_name, status: :offline)
          @users.upsert(u)
          @logger.info("user: registered #{u.username}")
          u
        end
        def ban(user_id:)
          u = @users.find(user_id) or raise OrionChat::NotFound, 'user not found'
          u.banned = true
          @users.upsert(u)
          u
        end
        def unban(user_id:)
          u = @users.find(user_id) or raise OrionChat::NotFound, 'user not found'
          u.banned = false
          @users.upsert(u)
          u
        end
      end
    end
  end
end
