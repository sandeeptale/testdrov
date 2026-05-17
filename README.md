# Project Aether

A single-screen Flutter app acting as the "Nervous System" for a global MMORPG event. Built with Flutter, Bloc/Cubit, and Firebase.

## Setup Instructions
1. Run `flutter pub get`
2. Run `dart aether_linter.dart` to verify code quality and concurrency safety.
3. If using a real Firebase instance, configure via `flutterfire configure`.

## Architecture Overview
- **State Management:** `flutter_bloc` (Cubit) is used for its predictability, separation of concerns, and clean testing capabilities.
- **Folder Structure:** Feature-first approach (`countdown`, `raid`, `chat`).
- **Concurrency Strategy:** An atomic Mutex lock (`synchronized`) is implemented in `RaidService` to prevent race conditions during high-frequency simultaneous joins.

## Firebase Optimization

"If 10,000 players are chatting simultaneously, how does this architecture reduce Firebase read costs?"

1. We use a single, paginated snapshot listener (`.limit(50)`) combined with cursor-based pagination, strictly controlling the maximum number of documents fetched upon initialization.
2. The UI handles state accumulation locally via Bloc/Cubit, eliminating the need to re-query historical messages whenever the widget tree rebuilds.
3. In a production environment, chat rooms would be partitioned by active shards and time windows, meaning clients only subscribe to recent deltas rather than absorbing the read cost of the entire global stream.

## Testing
Run the provided concurrency test to verify atomic behavior:
`flutter test test/raid_concurrency_test.dart`
