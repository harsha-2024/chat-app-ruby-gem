# frozen_string_literal: true

module OrionChat
  module Domain
    module Entities
      class Attachment
        attr_accessor :id, :filename, :content_type, :size_bytes, :url, :uploader_id, :metadata
        def initialize(id:, filename:, content_type:, size_bytes:, url:, uploader_id:, metadata: {})
          @id = id
          @filename = filename
          @content_type = content_type
          @size_bytes = size_bytes
          @url = url
          @uploader_id = uploader_id
          @metadata = metadata
        end
      end
    end
  end
end
