# frozen_string_literal: true

require 'logger'
require 'time'
require 'json'

require_relative 'orion_chat/version'
require_relative 'orion_chat/errors'
require_relative 'orion_chat/logger'
require_relative 'orion_chat/configuration'
require_relative 'orion_chat/types'

# Utils
require_relative 'orion_chat/utils/uuid'
require_relative 'orion_chat/utils/clock'
require_relative 'orion_chat/utils/text'

# Entities
require_relative 'orion_chat/domain/entities/user'
require_relative 'orion_chat/domain/entities/channel'
require_relative 'orion_chat/domain/entities/membership'
require_relative 'orion_chat/domain/entities/message'
require_relative 'orion_chat/domain/entities/reaction'
require_relative 'orion_chat/domain/entities/delivery_receipt'
require_relative 'orion_chat/domain/entities/attachment'

# Repositories (in-memory)
require_relative 'orion_chat/domain/repositories/in_memory/users_repository'
require_relative 'orion_chat/domain/repositories/in_memory/channels_repository'
require_relative 'orion_chat/domain/repositories/in_memory/memberships_repository'
require_relative 'orion_chat/domain/repositories/in_memory/messages_repository'
require_relative 'orion_chat/domain/repositories/in_memory/reactions_repository'
require_relative 'orion_chat/domain/repositories/in_memory/deliveries_repository'
require_relative 'orion_chat/domain/repositories/in_memory/attachments_repository'

# Adapters
require_relative 'orion_chat/adapters/transport/adapter'
require_relative 'orion_chat/adapters/transport/in_process_adapter'
require_relative 'orion_chat/adapters/notifications/adapter'
require_relative 'orion_chat/adapters/notifications/test_adapter'
require_relative 'orion_chat/adapters/storage/adapter'
require_relative 'orion_chat/adapters/storage/local_adapter'
require_relative 'orion_chat/adapters/moderation/adapter'
require_relative 'orion_chat/adapters/moderation/simple_list_adapter'

# Services
require_relative 'orion_chat/domain/services/event_bus'
require_relative 'orion_chat/domain/services/user_service'
require_relative 'orion_chat/domain/services/channel_service'
require_relative 'orion_chat/domain/services/presence_service'
require_relative 'orion_chat/domain/services/typing_service'
require_relative 'orion_chat/domain/services/message_service'
require_relative 'orion_chat/domain/services/delivery_service'
require_relative 'orion_chat/domain/services/search_service'
require_relative 'orion_chat/domain/services/moderation_service'
require_relative 'orion_chat/domain/services/notification_service'
require_relative 'orion_chat/domain/services/export_service'

module OrionChat
  class << self
    def configure
      yield configuration
    end

    def configuration
      @configuration ||= Configuration.new
    end

    def logger
      configuration.logger
    end
  end
end
