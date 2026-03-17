# Magic App

A **Magic: The Gathering** deck builder app for mobile, built with Flutter.

## Features

- **Authentication** — sign up and log in with email and password via Firebase Auth
- **Deck management** — create, edit, and delete decks with real-time sync via Firestore
- **Deck validation** — rules enforced automatically: 60–100 cards per deck, 4-copy limit per card (except basic lands)
- **Card browsing** — search the full Scryfall database with a card grid view
- **Deck viewer** — view deck cards grouped by type
- **User profile** — update display name and profile photo

## Navigation

The main screen uses an `IndexedStack` with three tabs via `NavigationBar`:

1. **Home** — deck building tips
2. **Decks** — manage your decks
3. **Cards** — browse and search cards

Sub-screens (deck builder, deck viewer, profile) are pushed onto the stack via `NavigationService`.
