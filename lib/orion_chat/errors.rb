# frozen_string_literal: true

module OrionChat
  class Error < StandardError; end
  class NotFound < Error; end
  class ValidationError < Error; end
  class PermissionDenied < Error; end
end
