# frozen_string_literal: true

module OrionChat
  module Domain
    module Entities
      class Channel
        attr_accessor :id, :kind, :name, :topic, :created_by, :created_at
        def initialize(id:, kind:, name:, topic: nil, created_by: nil, created_at: Time.now)
          @id = id
          @kind = kind # :group or :direct
          @name = name
          @topic = topic
          @created_by = created_by
          @created_at = created_at
        end
      end
    end
  end
end
