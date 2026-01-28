# OrionChat

A modular, headless‑style **Ruby chat gem** that implements **end‑to‑end chat features**: users, channels (group & DM), memberships, presence, typing, messages (text/replies/reactions/attachments/edits/deletes), delivery receipts (delivered/read), search, moderation (simple profanity filter), notifications (pluggable), storage for attachments (local adapter), transcript export, and an in‑process event bus for realtime simulation. Ships with in‑memory repositories and test adapters so you can run it immediately.

## Highlights
- **Users & Auth (library-level)**: register/ban/unban (no crypto auth included)
- **Channels**: group & direct (DM) with invites, kicks, and role tags
- **Presence**: online/away/offline + last_seen per user and channel join/leave
- **Typing**: start/stop typing events per channel
- **Messages**: send/edit/delete (soft), replies (threads), reactions, mentions, attachments
- **Delivery**: mark delivered/read, unread counts, per-user pointers
- **Search**: simple in‑memory full‑text index
- **Moderation**: pluggable profanity adapter (simple list included)
- **Notifications**: pluggable adapter (Test adapter included) for mentions/DMs
- **Storage**: local adapter to persist attachment bytes to disk
- **Event Bus**: in‑process pub/sub simulating realtime (can be swapped out)
- **Export**: export channel transcript to JSON/NDJSON

## Quickstart
```bash
bundle install
bundle exec ruby examples/demo_chat.rb
```

## Use as a Gem
```ruby
# Gemfile
gem 'orion_chat', path: '/path/to/orion_chat'
```

## Status
Reference implementation intended for extension in production: replace in‑memory repos & test adapters with your infra (DB, WebSockets, push, object storage), add auth, rate limiting, and privacy/compliance features.
