# frozen_string_literal: true

module OrionChat
  module Adapters
    module Notifications
      class TestAdapter < Adapter
        attr_reader :sent
        def initialize; @sent = []; end
        def notify(user_id:, title:, body:, data: {})
          @sent << { user_id: user_id, title: title, body: body, data: data, at: Time.now }
          OrionChat.logger.info("notify[test] user=#{user_id} title="#{title}"")
          true
        end
      end
    end
  end
end
