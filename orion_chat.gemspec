# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = 'orion_chat'
  spec.version       = File.read(File.expand_path('lib/orion_chat/version.rb', __dir__)).match(/VERSION\s*=\s*'([^']+)'/)[1]
  spec.authors       = ['Your Name']
  spec.email         = ['you@example.com']

  spec.summary       = 'Custom Ruby chat gem with end-to-end features.'
  spec.description   = 'Users, channels, presence, typing, messages, reactions, attachments, receipts, search, moderation, notifications, storage, and export.'
  spec.license       = 'MIT'

  spec.files = Dir['lib/**/*', 'README.md', 'LICENSE']
  spec.require_paths = ['lib']
  spec.required_ruby_version = '>= 3.0'
  spec.add_development_dependency 'bundler', '>= 2.3'
end
