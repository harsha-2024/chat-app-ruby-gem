# frozen_string_literal: true

module OrionChat
  class Configuration
    attr_accessor :logger, :transport_adapter, :notifications_adapter, :storage_adapter, :moderation_adapter
    attr_reader :repositories

    def initialize
      @logger = TaggedLogger.new($stdout)
      @transport_adapter = OrionChat::Adapters::Transport::InProcessAdapter.new
      @notifications_adapter = OrionChat::Adapters::Notifications::TestAdapter.new
      @storage_adapter = OrionChat::Adapters::Storage::LocalAdapter.new(root: './storage')
      @moderation_adapter = OrionChat::Adapters::Moderation::SimpleListAdapter.new(words: %w[foo bar baz])

      @repositories = {
        users: nil,
        channels: nil,
        memberships: nil,
        messages: nil,
        reactions: nil,
        deliveries: nil,
        attachments: nil
      }
    end
  end
end
