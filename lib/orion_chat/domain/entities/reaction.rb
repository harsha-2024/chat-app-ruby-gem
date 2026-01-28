# frozen_string_literal: true

module OrionChat
  module Domain
    module Entities
      class Reaction
        attr_accessor :message_id, :user_id, :emoji, :created_at
        def initialize(message_id:, user_id:, emoji:, created_at: Time.now)
          @message_id = message_id
          @user_id = user_id
          @emoji = emoji
          @created_at = created_at
        end
      end
    end
  end
end
