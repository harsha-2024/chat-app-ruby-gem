# frozen_string_literal: true

module OrionChat
  module Domain
    module Entities
      class Message
        attr_accessor :id, :channel_id, :sender_id, :kind, :content, :parent_id, :attachments, :deleted, :edited_at, :created_at
        def initialize(id:, channel_id:, sender_id:, kind: :text, content:, parent_id: nil, attachments: [], deleted: false, edited_at: nil, created_at: Time.now)
          @id = id
          @channel_id = channel_id
          @sender_id = sender_id
          @kind = kind
          @content = content
          @parent_id = parent_id # for replies/threads
          @attachments = attachments # array of Attachment ids
          @deleted = deleted
          @edited_at = edited_at
          @created_at = created_at
        end
      end
    end
  end
end
