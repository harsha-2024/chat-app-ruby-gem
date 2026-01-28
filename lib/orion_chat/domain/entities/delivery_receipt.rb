# frozen_string_literal: true

module OrionChat
  module Domain
    module Entities
      class DeliveryReceipt
        attr_accessor :message_id, :user_id, :status, :timestamp
        def initialize(message_id:, user_id:, status:, timestamp: Time.now)
          @message_id = message_id
          @user_id = user_id
          @status = status # :delivered or :read
          @timestamp = timestamp
        end
      end
    end
  end
end
