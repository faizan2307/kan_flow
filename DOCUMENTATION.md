# KanFlow — Complete Documentation

KanFlow is a real-time, multi-user Kanban board built with Flutter and Firebase — Trello-style
projects, drag-and-drop boards, task assignment, and in-app notifications. Built as a
learning/portfolio project using Clean Architecture + BLoC, with **no paid backend**: everything
runs on the Firebase client SDKs directly (Auth, Firestore, Cloud Messaging) plus on-device local
notifications and storage. No Cloud Functions, no server to host or pay for.

---

## Table of Contents

1. [Overview](#overview)
2. [Features](#features)
3. [Architecture](#architecture)
4. [Project Structure](#project-structure)
5. [Web Configuration (favicon, Google Sign-In, white-screen fixes)](#web-configuration)
6. [Firebase Setup](#firebase-setup)
7. [Getting Started](#getting-started)
8. [Running the App](#running-the-app)
9. [Deploying Firestore Rules & Indexes](#deploying-firestore-rules--indexes)
10. [Testing](#testing)
11. [Known Limitations](#known-limitations)
12. [Troubleshooting](#troubleshooting)

---

## Overview

KanFlow lets users create projects, build Kanban boards with columns and tasks, assign tasks to
team members, and receive notifications when tasks are assigned to them. Everything is client-side
with Firebase handling Auth, Firestore database, and Cloud Messaging tokens. Local notifications
are shown via `flutter_local_notifications` on Android/iOS/macOS.

**Key design constraint:** No Cloud Functions and no custom backend (to keep this a free Spark-plan
project). Features that would normally need a server were redesigned to work entirely from the
client — e.g. notifications are written directly into another user's Firestore subcollection and
delivered as local notifications when the recipient's app is open.

---

## Features

| Area | What's included |
|------|----------------|
| **Auth** | Email/password sign-up & sign-in, Google sign-in, password reset, session persistence |
| **Projects** | Create/edit/delete projects, color-coded, live member list with roles (owner/admin/member/viewer), invite by email |
| **Board** | Kanban columns with drag-and-drop tasks, fractional ordering (no re-indexing on drop), WIP limits per column, column create/rename/delete |
| **Tasks** | Title, description, priority, due date, assignee; task detail sheet to edit or delete; overdue/at-risk indicators |
| **Notifications** | In-app feed (assigned-to-you, etc.) backed by a live Firestore listener, surfaced as an in-app banner via local notifications, with "mark all read" |
| **Cross-platform** | Android, iOS, macOS from one codebase; web supported with guarded FCM/notifications |
| **Theming** | Light/dark/system, remembered on-device (Hive) |
| **Offline awareness** | Connectivity banner when the device loses network; graceful error handling instead of hanging |

---

## Architecture

Clean Architecture with one `features/<feature>/{data,domain,presentation}` slice per feature
(`auth`, `projects`, `board`, `notifications`), wired together with `get_it` (see
`lib/core/di/injection_container.dart`).

### Layers

```
lib/
  app/                 # theme (AppTheme), go_router setup (app_router.dart)
  core/                # DI, error types, network info, notifications, theme
    di/injection_container.dart   # GetIt registrations
    notifications/notification_service.dart  # FCM + local notifications
    network/connectivity_banner.dart  # offline banner
    theme/theme_cubit.dart        # light/dark/system theme state
  features/
    auth/              # auth BLoC, login/register/forgot-password pages
    projects/          # projects BLoC, projects page, project cards
    board/             # board BLoC, board page, columns, task sheets
    notifications/     # notifications BLoC, notification widgets
  firebase_options.dart  # FlutterFire config per platform
```

- **domain** — entities (`freezed`), repository interfaces, use cases. Pure Dart, no Firebase imports.
- **data** — models, Firestore data sources, repository implementations. Converts
  Firestore/`FirebaseException`s into typed `Failure`s via `dartz`'s `Either`.
- **presentation** — `flutter_bloc` blocs/cubits + widgets. A bloc subscribes to a domain stream
  (e.g. `watchBoard`) and re-emits state; user actions dispatch events that call use cases.

### Navigation

`go_router` is driven by `AuthBloc` state via a `refreshListenable` bridge (`GoRouterRefreshStream`
in `lib/app/router/app_router.dart`):

- `/splash` — auth state resolution
- `/login` — email/password login
- `/register` — sign-up
- `/forgot-password` — password reset
- `/home` — projects list (authenticated)
- `/board/:projectId` — Kanban board for a project

---

## Web Configuration

### Favicon

The web favicon uses an SVG Kanban board icon matching `Icons.view_kanban_rounded`:

- `web/favicon.svg` — dark blue background (#1a237e), three columns (#303f9f), task cards (#5c6bc0)
- `web/index.html:32` — `<link rel="icon" type="image/svg+xml" href="favicon.svg"/>`

Modern browsers support SVG favicons natively.

### Google Sign-In on Web

Two changes were required to fix the web "ClientID not set" / "serverClientId not supported on Web"
errors:

1. `web/index.html:21` — Google Sign-In client ID meta tag:
   ```html
   <meta name="google-signin-client_id"
         content="102353825177-ubknebb030thptkrm1s22qth1fik05ol.apps.googleusercontent.com">
   ```

2. `lib/main.dart:37-40` — `serverClientId` is `null` on web (the meta tag above provides the
   client ID instead), and the real `serverClientId` is used on mobile:
   ```dart
   await GoogleSignIn.instance.initialize(
     serverClientId:
         kIsWeb ? null : "102353825177-ubknebb030thptkrm1s22qth1fik05ol.apps.googleusercontent.com",
   );
   ```

3. `lib/features/auth/presentation/pages/login_page.dart` — on web, `GoogleSignIn.authenticate()`
   is unsupported (throws `UnimplementedError`). Instead, the page renders the web GSI button via
   `GoogleSignInPlugin.renderButton()` and subscribes to `GoogleSignIn.instance.authenticationEvents`
   to receive the `idToken`, which is then exchanged with Firebase via `signInWithCredential`.
   Mobile flow (email/password + Google via `authenticate()`) is unchanged.

### White-Screen Fixes (Web)

All Firebase/notification code paths that crash on web are guarded with `kIsWeb`:

| File | Guard |
|------|-------|
| `lib/main.dart` | `FirebaseMessaging.onBackgroundMessage` skipped on web; `NotificationService.initialize()` skipped on web |
| `lib/core/notifications/notification_service.dart` | `initialize()`, `fcmToken`, `deleteToken()`, `onTokenRefresh`, `_showForegroundNotification()`, `showLocal()` all return early/no-op on web |

The Firestore-based notifications feed still works in-app on web — only FCM push tokens and local
notifications are skipped.

---

## Firebase Setup

### Firebase project

- **Project ID:** `kanflow-4d682`
- **Config file:** `lib/firebase_options.dart` (generated by `flutterfire configure`)
- **Platforms:** web, Android, iOS, macOS

### Enabled Firebase services

- **Authentication** — Email/Password + Google
- **Firestore** — database for projects, boards, tasks, notifications
- **Cloud Messaging** — FCM tokens (mobile only; no-op on web)

### `lib/firebase_options.dart` structure

Web config (`kanflow-4d682`):
- `apiKey`, `appId` (`1:102353825177:web:...`), `messagingSenderId` (`102353825177`),
- `projectId` (`kanflow-4d682`), `authDomain`, `storageBucket`

Android / iOS / macOS configs with their own `appId`s and OAuth client IDs.

---

## Getting Started

### Prerequisites

- Flutter 3.35+ / Dart 3.9+
- A Firebase project (Spark/free plan is enough) with **Authentication** (Email/Password + Google),
  **Firestore**, and **Cloud Messaging** enabled
- The [FlutterFire CLI](https://firebase.google.com/docs/flutter/setup) if pointing at your own
  Firebase project

### Initial setup

```bash
# Clone the repo
git clone https://github.com/faizan2307/kan_flow.git
cd kan_flow

# Install dependencies
flutter pub get

# Generate freezed/json_serializable code (*.freezed.dart, *.g.dart)
dart run build_runner build --delete-conflicting-outputs
```

### Pointing at your own Firebase project

```bash
firebase login
flutterfire configure
```

This regenerates `lib/firebase_options.dart` and platform config files
(`GoogleService-Info.plist` / `google-services.json`).

Then deploy Firestore security rules and indexes (see below).

---

## Running the App

```bash
# Pick a connected device/simulator
flutter run

# macOS specifically
flutter run -d macos

# Chrome web (verified working — no white screen)
flutter run -d chrome

# Release build for web
flutter build web --release
```

---

## Deploying Firestore Rules & Indexes

Security rules are the actual access-control boundary (clients talk to Firestore directly), so
this must be deployed before testing against a real project:

```bash
firebase deploy --only firestore:rules,firestore:indexes
```

Skipping this leaves your Firestore database with **no access control**.

Files:
- `firestore.rules` — security rules (mirrors domain-layer `ProjectRole` checks)
- `firestore.indexes.json` — composite indexes required by queries

---

## Testing

```bash
flutter test
```

Tests cover auth domain value objects, board use cases (create task, move task, assign task), and
widget tests.

---

## Known Limitations

1. **No real push notifications while the app is fully closed** — by design, to avoid a paid
   backend (Cloud Functions). FCM plumbing is fully wired (`notification_service.dart`) so adding
   a real push sender later is a backend-only change — no client changes needed.

2. **Google Sign-In on iOS/macOS** needs the app's own OAuth client configured in the Firebase
   console if you re-point at your own project (the `GIDClientID` / URL scheme in each platform's
   `Info.plist` must match).

3. **iOS/macOS builds without a paid Apple Developer account** can't hold the Push Notifications
   entitlement — FCM token retrieval silently no-ops on those platforms (local, in-app
   notifications are unaffected).

4. **Web**: FCM service worker and local notifications are not supported; the notifications feed
   still works in-app. The favicon uses SVG (supported by modern browsers).

---

## Troubleshooting

| Problem | Cause | Fix |
|---------|-------|-----|
| White screen on web | Missing Google Sign-In client ID meta tag | Add `<meta name="google-signin-client_id">` to `web/index.html` |
| `"serverClientId is not supported on Web"` | `google_sign_in_web` rejects non-null `serverClientId` | Pass `serverClientId: null` on web (see `lib/main.dart`) |
| `origin_mismatch` (Error 400) on Google Sign-In | Localhost isn't registered as an authorized origin in Google Cloud Console | In GCP Console → APIs & Services → Credentials → edit your OAuth client → add `http://localhost:<port>` (and your production domain) under **Authorized JavaScript origins** |
| FCM service worker MIME error on localhost | Rewrite rules serve `index.html` for `firebase-messaging-sw.js` | FCM init is skipped on web (guarded by `kIsWeb`) |
| `Undefined name 'kIsWeb'` | Missing import | `import 'package:flutter/foundation.dart' show kIsWeb;` |
| No access control on Firestore | Rules not deployed | `firebase deploy --only firestore:rules` |

---

## Commit & Push

All changes are committed to `main` and pushed to
`https://github.com/faizan2307/kan_flow.git`.
