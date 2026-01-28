# frozen_string_literal: true

$LOAD_PATH.unshift(File.expand_path('../lib', __dir__))
require 'orion_chat'

# --- Configure ---
OrionChat.configure do |c|
  c.transport_adapter   = OrionChat::Adapters::Transport::InProcessAdapter.new
  c.notifications_adapter= OrionChat::Adapters::Notifications::TestAdapter.new
  c.storage_adapter      = OrionChat::Adapters::Storage::LocalAdapter.new(root: './tmp_storage')
  c.moderation_adapter   = OrionChat::Adapters::Moderation::SimpleListAdapter.new(words: %w[foo bar baz])

  c.repositories[:users]       = OrionChat::Domain::Repositories::InMemory::UsersRepository.new
  c.repositories[:channels]    = OrionChat::Domain::Repositories::InMemory::ChannelsRepository.new
  c.repositories[:memberships] = OrionChat::Domain::Repositories::InMemory::MembershipsRepository.new
  c.repositories[:messages]    = OrionChat::Domain::Repositories::InMemory::MessagesRepository.new
  c.repositories[:reactions]   = OrionChat::Domain::Repositories::InMemory::ReactionsRepository.new
  c.repositories[:deliveries]  = OrionChat::Domain::Repositories::InMemory::DeliveriesRepository.new
  c.repositories[:attachments] = OrionChat::Domain::Repositories::InMemory::AttachmentsRepository.new
end

cfg = OrionChat.configuration

bus      = OrionChat::Domain::Services::EventBus.new(adapter: cfg.transport_adapter)
users    = OrionChat::Domain::Services::UserService.new(users_repo: cfg.repositories[:users])
channels = OrionChat::Domain::Services::ChannelService.new(channels_repo: cfg.repositories[:channels], memberships_repo: cfg.repositories[:memberships])
pres     = OrionChat::Domain::Services::PresenceService.new(users_repo: cfg.repositories[:users], bus: bus)
typing   = OrionChat::Domain::Services::TypingService.new(bus: bus)
search   = OrionChat::Domain::Services::SearchService.new
mod      = OrionChat::Domain::Services::ModerationService.new
notify   = OrionChat::Domain::Services::NotificationService.new
msgs     = OrionChat::Domain::Services::MessageService.new(messages_repo: cfg.repositories[:messages], reactions_repo: cfg.repositories[:reactions], attachments_repo: cfg.repositories[:attachments], users_repo: cfg.repositories[:users], memberships_repo: cfg.repositories[:memberships], bus: bus, moderation_svc: mod, search_svc: search, notifications_svc: notify, storage_adapter: cfg.storage_adapter)
read     = OrionChat::Domain::Services::DeliveryService.new(deliveries_repo: cfg.repositories[:deliveries], bus: bus)
exporter = OrionChat::Domain::Services::ExportService.new(messages_repo: cfg.repositories[:messages])

# --- Register users ---
alice = users.register(username: 'alice', display_name: 'Alice')
bob   = users.register(username: 'bob',   display_name: 'Bob')

# --- Presence ---
pres.set_presence(user_id: alice.id, status: :online)
pres.set_presence(user_id: bob.id,   status: :online)

# --- Create channels ---
dm = channels.create_direct(user_a: alice.id, user_b: bob.id)

# --- Subscribe to events ---
bus.subscribe("channel:#{dm.id}") { |evt| puts "EVENT: #{evt[:type]} -> #{evt.inspect}" }

# --- Typing ---
typing.start(channel_id: dm.id, user_id: alice.id)
typing.stop(channel_id: dm.id,  user_id: alice.id)

# --- Send messages ---
msg1 = msgs.send_text(channel_id: dm.id, sender_id: alice.id, content: 'Hi Bob!')
msg2 = msgs.send_text(channel_id: dm.id, sender_id: bob.id,   content: 'Hey @alice — welcome!')

# --- Edit & react ---
msgs.edit_message(message_id: msg1.id, editor_id: alice.id, new_content: 'Hi Bob!!')
msgs.react(message_id: msg2.id, user_id: alice.id, emoji: '👍')

# --- Delivery receipts ---
read.mark_delivered(message_id: msg1.id, user_id: bob.id)
read.mark_read(message_id: msg1.id, user_id: bob.id)
puts "Unread for Alice: #{read.unread_count(channel_id: dm.id, user_id: alice.id, messages_repo: cfg.repositories[:messages])}"

# --- Attachment ---
io = StringIO.new('fake-binary-data')
msgs.upload_and_attach(channel_id: dm.id, sender_id: alice.id, io: io, filename: 'hello.txt', content_type: 'text/plain')

# --- Search ---
res = search.query(channel_id: dm.id, q: 'welcome')
puts "Search hits: #{res.size}"

# --- Export transcript ---
File.open('dm_transcript.json', 'w') { |f| exporter.export_channel_json(channel_id: dm.id, io: f) }
puts 'Transcript exported to dm_transcript.json'

puts "
Done."
