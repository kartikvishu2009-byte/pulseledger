# PulseLedger

A full-stack personal finance, recurring subscription tracker, and savings goal planner built with **Flutter**, **Serverpod 4.2**, **PostgreSQL**, **Redis caching**, and **real-time streaming**.

## Features

- **Real User Authentication** — Passwordless Email OTP authentication via `serverpod_auth_idp` (Sign Up, Sign In, Sign Out, JWT session management, and automatic token refresh).
- **Strict User Isolation** — Every PostgreSQL table (`ledger_transaction`, `category_budget`, `subscription`, `savings_goal`, `user_preference`) is scoped by `ownerId` (`UuidValue`) with indexes, and every domain endpoint sets `requireLogin => true`.
- **Smart Dashboard & Analytics** — All-time balance, monthly income/expenses, net cashflow, savings rate %, 6-month grouped cashflow trend chart, and category breakdown donut chart.
- **Redis Caching & Telemetry** — `DashboardEndpoint.getSummary` uses Serverpod's global cache (Redis when enabled, with automatic local fallback) with TTL and instant invalidation on any data mutation.
- **Real-Time Live Sync** — `DashboardEndpoint.watchUpdates` streams live change events over `session.messages` (`MessageScope.auto` — Redis pub/sub in multi-server production) so open tabs update automatically.
- **Transactions Ledger** — Create, edit, delete, filter by month/type/category, search across title/note/account, and export filtered entries to RFC 4180 CSV.
- **Monthly Category Budgets** — Configurable limits & alert thresholds (`ok` / `warning` / `exceeded`) with live utilization bars.
- **Recurring Subscriptions** — Normalized monthly & annualized burn rate KPIs, active/paused toggle, upcoming 14-day renewals, and one-click atomic **Pay Renewal** (logs an expense transaction and advances `nextRenewalDate` in a single DB transaction).
- **Savings Goals** — Custom icons, accent colors, target dates, progress bars, and atomic **Contribute** (updates `savedCents` and logs a linked savings transaction).
- **Demo Data & Multi-Currency** — One-click **Load Demo Data** (6 months of realistic history), USD/INR/EUR/GBP formatting, and light/dark themes.

## Architecture

```text
pulseledger/
├── pulseledger_server/   # Serverpod 4.2 backend, PostgreSQL migrations, Redis cache, auth & web hosting
├── pulseledger_client/   # Generated type-safe Dart RPC client
└── pulseledger_flutter/  # Responsive Material 3 Flutter Web & multi-platform app
```

### Server Endpoints (Protected)

- `transaction`: `listTransactions`, `createTransaction`, `updateTransaction`, `deleteTransaction`, `exportCsv`
- `budget`: `listBudgetStatuses`, `upsertBudget`, `deleteBudget`
- `subscription`: `listSubscriptions`, `createSubscription`, `toggleSubscription`, `paySubscriptionRenewal`, `deleteSubscription`
- `goal`: `listGoals`, `createGoal`, `contributeToGoal`, `deleteGoal`
- `dashboard`: `getSummary`, `getPreferences`, `updatePreferences`, `seedSampleData`, `clearAllUserData`, `watchUpdates`

## Running Locally

### Prerequisites
- Flutter SDK & Dart SDK
- Serverpod CLI (`dart pub global activate serverpod_cli`)
- *(Optional)* Docker Desktop for local Redis; embedded PostgreSQL works out of the box with no Docker required!

### Steps

```bash
# 1. Start the Serverpod server (starts embedded PostgreSQL & runs migrations automatically)
cd pulseledger_server
serverpod start

# 2. Run the Flutter app (in another terminal)
cd pulseledger_flutter
flutter run -d chrome
```

### Running Checks & Tests

```bash
# Server analysis & integration tests (uses embedded PostgreSQL)
cd pulseledger_server
dart analyze
dart test -j 1

# Flutter analysis, widget tests, and web build bundled into server/web/app
cd pulseledger_flutter
flutter analyze
flutter test
flutter build web --base-href / --output ../pulseledger_server/web/app
```

## Security Notes

- `config/passwords.yaml` and `.scloud/` are excluded via `.gitignore` and must never be committed.
- All user endpoints verify `requireLogin` and enforce `ownerId` ownership checks on every query and mutation.

## Built With

- Flutter & Material 3 (`google_fonts`)
- Serverpod 4.2.0 (`serverpod_auth_idp`, `serverpod_cloud_storage`)
- PostgreSQL (embedded locally, managed on Serverpod Cloud)
- Redis-ready caching & MessageCentral real-time streaming
