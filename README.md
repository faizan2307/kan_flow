# KanFlow

A real-time, multi-user Kanban board built with Flutter and Firebase — Trello-style
projects, drag-and-drop boards, task assignment, and in-app notifications.
Built as a learning/portfolio project using Clean Architecture + BLoC, with
**no paid backend**: everything runs on the Firebase client SDKs directly
(Auth, Firestore, Cloud Messaging) plus on-device local notifications and
storage. No Cloud Functions, no server to host or pay for.

## Features

- **Auth** — email/password and Google sign-in, password reset, session
  persistence.
- **Projects** — create/edit/delete projects, color-coded, live member list
  with roles (owner/admin/member/viewer), invite by email.
- **Board** — Kanban columns with drag-and-drop tasks, fractional ordering
  (no re-indexing on drop), WIP limits per column, column create/rename/
  delete.
- **Tasks** — title, description, priority, due date, assignee; a task
  detail sheet to edit or delete; overdue/at-risk indicators.
- **Notifications** — an in-app feed (assigned-to-you, etc.) backed by a
  live Firestore listener, surfaced as an in-app banner via local
  notifications, with a "mark all read" action.
- **Cross-platform** — Android, iOS and macOS from one codebase.
- **Theming** — light/dark/system, remembered on-device (Hive).
- **Offline awareness** — a banner appears when the device loses
  connectivity; every write already degrades to a friendly error instead of
  hanging.

## Architecture

Clean Architecture, one `features/<feature>/{data,domain,presentation}` slice
per feature (`auth`, `projects`, `board`, `notifications`), wired together
with `get_it` (see [`lib/core/di/injection_container.dart`](lib/core/di/injection_container.dart)).

- **domain** — entities (`freezed`), repository interfaces, use cases. Pure
  Dart, no Firebase imports.
- **data** — models, Firestore data sources, repository implementations.
  Converts Firestore/`FirebaseException`s into typed `Failure`s via `dartz`'s
  `Either`.
- **presentation** — `flutter_bloc` blocs/cubits + widgets. A bloc typically
  subscribes to a domain stream (e.g. `watchBoard`) and re-emits state; user
  actions dispatch events that call use cases.

Navigation is `go_router`, driven by `AuthBloc`'s state via a
`refreshListenable` bridge (see [`lib/app/router/app_router.dart`](lib/app/router/app_router.dart)).

## Why there's no server

This project deliberately has **no Cloud Functions and no custom backend** —
it's a portfolio piece, and Cloud Functions require Firebase's paid Blaze
plan. Every feature that would normally live server-side was redesigned to
work entirely from the client:

- **Notifications** are written directly from one client into another
  user's `/users/{uid}/notifications` subcollection (e.g. assigning a task
  writes into the assignee's feed) and delivered as a **local** notification
  the moment the recipient's app is listening — not a real push while their
  app is fully closed or the device is asleep. That would need a server (or
  Cloud Functions) to call the FCM Admin API when a Firestore document is
  written.
- **FCM plumbing is still wired correctly** (permission request, token
  storage on the user's profile, foreground/background/terminated tap
  handling in [`lib/core/notifications/notification_service.dart`](lib/core/notifications/notification_service.dart)) so
  that adding a real push sender later is a backend-only change — no client
  changes needed. Every FCM call is wrapped defensively, since a free Apple
  Developer account can't provision the Push Notifications capability;
  those calls simply no-op instead of crashing.
- **Security rules do the enforcement a server normally would.** Since
  clients talk to Firestore directly, [`firestore.rules`](firestore.rules) — not client-side
  checks — is the actual access-control boundary. The domain layer's
  `ProjectRole` checks (`canEditTasks`, `canManageMembers`, ...) exist purely
  for instant UI feedback and are mirrored in the rules.

## Project structure

```
lib/
  app/                 # theme, go_router setup
  core/                # DI, error types, network info, notifications, theme
  features/
    auth/
    projects/
    board/
    notifications/
firestore.rules         # the real access-control layer (see above)
firestore.indexes.json  # composite index required by the projects query
```

## Getting started

### Prerequisites

- Flutter 3.35+ / Dart 3.9+
- A Firebase project (Spark/free plan is enough) with **Authentication**
  (Email/Password + Google), **Firestore**, and **Cloud Messaging** enabled
- The [FlutterFire CLI](https://firebase.google.com/docs/flutter/setup) if
  you're pointing this at your own Firebase project

### Setup

```bash
flutter pub get

# Generates the freezed/json_serializable code (*.freezed.dart, *.g.dart)
dart run build_runner build --delete-conflicting-outputs
```

This repo already includes a working Firebase config
(`lib/firebase_options.dart`, the platform `GoogleService-Info.plist` /
`google-services.json` files) for the project's own Firebase backend. To
point the app at your **own** Firebase project instead:

```bash
firebase login
flutterfire configure
```

Then deploy the security rules and index (see below) to your project.

### Deploy Firestore rules & indexes

```bash
firebase deploy --only firestore:rules,firestore:indexes
```

Skipping this leaves your Firestore database with **no access control** —
do this before testing against a real project.

### Run it

```bash
flutter run                 # picks a connected device/simulator
flutter run -d macos
flutter run -d chrome       # not officially supported, but often works
```

### Tests

```bash
flutter test
```

## Known limitations

- No real push notifications while the app is fully closed (see above) —
  by design, to avoid a paid backend.
- Google Sign-In on iOS/macOS needs the app's own OAuth client configured in
  the Firebase console if you re-point this at your own project (the
  `GIDClientID` / URL scheme in each platform's `Info.plist` must match).
- iOS/macOS builds without a paid Apple Developer account can't hold the
  Push Notifications entitlement — FCM token retrieval silently no-ops on
  those platforms (local, in-app notifications are unaffected).
