# frozen_string_literal: true

module OrionChat
  module Adapters
    module Notifications
      class Adapter
        def notify(user_id:, title:, body:, data: {}); raise NotImplementedError; end
      end
    end
  end
end
