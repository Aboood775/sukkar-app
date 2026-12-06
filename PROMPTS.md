# Claude Code prompts — El Abd Concept App

Put CLAUDE.md in the project root first. Run the prompts in order, one per session or after `/clear`.
After each phase: run the app, test it, commit.

---

## Phase 0 — Setup
```
Read CLAUDE.md. Create the Flutter project structure exactly as described: add dependencies (riverpod + generator, go_router, freezed, json_serializable, supabase_flutter, flutter_dotenv, google_fonts, cached_network_image, flutter_localizations, intl), set up build_runner, app theme (palette + Cairo font), Arabic/English localization with RTL default Arabic, go_router with bottom navigation (Home, Menu, AI Assistant, Orders, Profile) using placeholder screens, and a Supabase client provider reading from .env. Add .env.example and .gitignore. Make sure flutter analyze is clean and the app runs.
```

## Phase 1 — Database
```
Read CLAUDE.md. Create Supabase migrations in supabase/migrations for all tables in the schema with RLS policies, and supabase/seed.sql with realistic data: 5 categories, ~40 Egyptian sweets/cakes/bakery products with EGP prices and Arabic+English names, options for cakes (sizes), 6 branches in Cairo/Zagazig with real-looking coordinates, 3 offers. Use placeholder image URLs from a single configurable base path. Explain how I apply them with the Supabase CLI.
```

## Phase 2 — Menu & product
```
Read CLAUDE.md. Implement features/menu and features/product end to end (data/domain/presentation): categories list, products grid per category, search, product details screen with options and quantity. Home screen: offers carousel + featured products. Handle loading/error/empty states. All strings in ARB.
```

## Phase 3 — Cart & checkout
```
Read CLAUDE.md. Implement features/cart (persisted locally) and features/checkout: delivery or pickup, branch selection, address, order summary, place order into Supabase orders + order_items. Cart badge on bottom nav.
```

## Phase 4 — Auth, profile, orders
```
Read CLAUDE.md. Implement Supabase email auth (sign up / login / logout), profile screen, guard checkout behind login, orders history list, and order details screen with realtime status updates via Supabase Realtime.
```

## Phase 5 — Branches map
```
Read CLAUDE.md. Implement features/branches with flutter_map: all branches as markers, nearest branch using device location (geolocator), branch details bottom sheet with call + directions.
```

## Phase 6 — AI assistant (the key feature)
```
Read CLAUDE.md. Create Supabase Edge Function supabase/functions/ai-assistant (TypeScript) implementing the AI assistant with function calling and the tools listed in CLAUDE.md, querying the database for real products only. Then implement features/ai_assistant in Flutter: chat UI (RTL, message bubbles, typing indicator), suggested starter prompts in Egyptian Arabic, product cards inside the chat, cart actions applied with undo chips. Explain how to set the LLM key as an Edge Function secret and deploy.
```

## Phase 7 — Voice + recommendations
```
Read CLAUDE.md. Add voice input to the AI assistant using speech_to_text (Arabic Egypt locale ar-EG) with a hold-to-talk mic button. Add a "Recommended for you" section on Home powered by a new edge function that uses the user's order history and the current season/occasion.
```

## Phase 8 — Polish & portfolio
```
Read CLAUDE.md. Polish: splash screen with "Concept app – unofficial" note, about screen, animations (hero on product images, subtle transitions), empty-state illustrations, app icon placeholder. Then write a professional README.md: overview, features, screenshots section placeholders, architecture diagram (mermaid), tech stack, setup steps, AI assistant design, and the unofficial-concept disclaimer.
```

---

### Tips
- Start Claude Code in plan mode for big phases (Shift+Tab) and approve the plan before it writes code.
- If something breaks: paste the exact error and say "fix it without changing the architecture in CLAUDE.md".
- Commit after every phase so you can roll back.
