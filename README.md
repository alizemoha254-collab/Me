# Mobile app architecture

A launch-ready architecture for a cross-platform (iOS + Android) mobile app, optimised for getting to real users quickly.

## Overview

```mermaid
flowchart LR
  subgraph App["Mobile app (Expo / React Native)"]
    A1[Screens<br/>Expo Router]
    A2[Data layer<br/>TanStack Query]
    A3[On-device<br/>cache, secure keys]
  end
  subgraph Backend["Backend (Supabase)"]
    B1[Auth]
    B2[Postgres + RLS]
    B3[Storage]
    B4[Edge functions]
  end
  subgraph Services
    C1[Push - Expo Push]
    C2[Crash reports - Sentry]
    C3[Analytics - PostHog]
  end
  App --> Backend --> Services
```

## Stack

| Layer | Choice | Why |
|---|---|---|
| App | Expo (React Native) | One codebase for iOS and Android |
| Navigation | Expo Router | File-based screens, free deep links |
| Server data | TanStack Query | Caching, loading and error states |
| Backend | Supabase | Auth, Postgres, storage, no servers to run |
| Security | Row Level Security | Database enforces who sees what |
| Secrets | Edge functions | Payment and API keys never ship in the app |
| Builds | EAS Build | Store-ready builds in the cloud |
| Updates | EAS Update | Over-the-air JavaScript fixes |
| Monitoring | Sentry, PostHog | Crashes and usage |

## Release pipeline

GitHub → EAS Build → beta testers (TestFlight / Play internal testing) → live users, with OTA fixes via EAS Update.

## Docs

- [Screens and navigation](docs/navigation.md)
- [Database and row level security](docs/database-security.md)
- [Launch checklist](docs/launch-checklist.md)
- [Example schema and policies](supabase/posts.sql)

## Open questions

- What the app does and its 3–5 core features (decides the tables, payments, real-time needs).
