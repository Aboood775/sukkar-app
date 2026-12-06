# El Abd Concept App — CLAUDE.md

> Unofficial concept / portfolio project inspired by El Abd Patisserie (حلواني العبد).
> Not affiliated with the brand. Do NOT ship to stores under the brand name or logo.
> Show a "Concept app – unofficial" note on the splash/about screen and in the README.

## Product
Flutter ordering app for an Egyptian patisserie chain, with an AI ordering assistant.

### Core features
- Menu by category (Gateaux, Oriental sweets, Cakes, Ice cream, Bakery) with images and prices (EGP).
- Product details, size/qty options, add to cart.
- Cart, checkout (Delivery / Pickup), choose branch.
- Branches map + nearest branch.
- Auth (email + phone OTP later), profile, order history, order status in realtime.
- Offers / seasonal banners (Ramadan, Eid, birthdays).
- Arabic (default, RTL) + English.

### AI features
1. **Chat ordering assistant**: natural language in Egyptian Arabic → suggests items and adds to cart via function calling.
2. **Voice ordering**: speech-to-text → same assistant.
3. **Recommendations**: based on order history + upcoming occasion.
4. **Cake designer**: user describes a cake → generated preview image (optional, last phase).

## Tech stack
- Flutter (latest stable), Dart 3, Material 3.
- State: **Riverpod** (riverpod_generator / code gen).
- Routing: **go_router**.
- Models: **freezed** + **json_serializable**.
- Backend: **Supabase** (Postgres, Auth, Storage, Realtime, Edge Functions).
- AI: LLM called **only from a Supabase Edge Function** (`ai-assistant`). API keys never in the Flutter app.
- Maps: `google_maps_flutter` or `flutter_map` (OpenStreetMap) — prefer flutter_map (no key needed).
- Voice: `speech_to_text`.
- i18n: `flutter_localizations` + ARB files. RTL must work everywhere.
- Images: `cached_network_image`.

## Architecture (feature-first, clean-ish)
```
lib/
  main.dart
  app/                 # app widget, router, theme, localization setup
  core/                # constants, errors, utils, widgets shared, supabase client provider
  features/
    auth/
    menu/
    product/
    cart/
    checkout/
    orders/
    branches/
    offers/
    ai_assistant/
    profile/
  l10n/                # app_ar.arb, app_en.arb
```
Each feature:
```
feature_x/
  data/        # datasources (supabase), repositories impl, DTOs
  domain/      # entities (freezed), repository interfaces
  presentation/# screens, widgets, providers (riverpod)
```

## Supabase schema (initial)
- `categories(id, name_ar, name_en, image_url, sort_order)`
- `products(id, category_id, name_ar, name_en, description_ar, description_en, price, image_url, is_available, tags text[])`
- `product_options(id, product_id, name_ar, name_en, price_delta)`
- `branches(id, name_ar, name_en, address, lat, lng, phone, opening_hours)`
- `profiles(id -> auth.users, full_name, phone, default_address)`
- `orders(id, user_id, branch_id, type ['delivery','pickup'], status ['pending','preparing','on_the_way','ready','delivered','cancelled'], total, address, created_at)`
- `order_items(id, order_id, product_id, option_id, qty, unit_price)`
- `offers(id, title_ar, title_en, image_url, product_ids uuid[], starts_at, ends_at)`
- RLS ON for all tables. Public read for catalog tables; users read/write only their own orders/profile.
- Migrations live in `supabase/migrations/`. Seed data in `supabase/seed.sql` (realistic Egyptian sweets, EGP prices).

## AI assistant (Edge Function `ai-assistant`)
- Input: `{ messages, cart, locale }`.
- Uses LLM function calling with tools:
  - `search_menu(query, max_price?, category?)`
  - `add_to_cart(product_id, option_id?, qty)`
  - `get_branches(near_lat?, near_lng?)`
  - `get_offers()`
- Returns assistant text + list of cart actions; the app applies cart actions locally and shows them as chips the user can undo.
- System prompt: friendly Egyptian Arabic, only answers about the menu/orders, never invents products or prices (must use `search_menu`).

## Conventions
- No business logic in widgets. Widgets → providers → repositories.
- All user-facing strings in ARB files. No hardcoded text.
- Prices formatted as `120 ج.م` in Arabic, `EGP 120` in English.
- Handle loading / error / empty states on every screen.
- Run `dart run build_runner build -d` after changing freezed/riverpod files.
- Before finishing any task: `flutter analyze` must be clean and the app must build.
- Keep commits small, one feature per commit, conventional commit messages.

## Design
- Warm patisserie palette (deep red/burgundy + cream + gold accents), rounded cards, big product photos.
- Arabic font: Cairo or Tajawal (google_fonts).
- Bottom nav: Home, Menu, AI Assistant, Orders, Profile.

## Secrets
- `.env` (via `flutter_dotenv`) holds only `SUPABASE_URL` and `SUPABASE_ANON_KEY`. `.env` is gitignored; commit `.env.example`.
- LLM key only in Supabase Edge Function secrets.
