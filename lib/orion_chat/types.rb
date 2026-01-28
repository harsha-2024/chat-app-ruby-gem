# frozen_string_literal: true

module OrionChat
  module Types
    PRESENCE_STATES = %i[offline online away].freeze
    CHANNEL_KINDS = %i[group direct].freeze
    MESSAGE_KINDS = %i[text image file system].freeze
    RECEIPT_STATUS = %i[delivered read].freeze
  end
end
