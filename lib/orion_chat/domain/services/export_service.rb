# frozen_string_literal: true

module OrionChat
  module Domain
    module Services
      class ExportService
        def initialize(messages_repo:)
          @messages = messages_repo
        end
        def export_channel_json(channel_id:, io:)
          io.write('[')
          first = true
          @messages.for_channel(channel_id).each do |m|
            obj = { id: m.id, at: m.created_at, sender_id: m.sender_id, kind: m.kind, content: m.content, parent_id: m.parent_id, deleted: m.deleted }
            io.write(',') unless first
            io.write(obj.to_json)
            first = false
          end
          io.write(']')
          io
        end
      end
    end
  end
end
