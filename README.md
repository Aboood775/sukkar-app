# El Abd — Concept Ordering App

> **Concept app – unofficial.** A portfolio project inspired by El Abd Patisserie (حلواني العبد).
> Not affiliated with or endorsed by the brand, and not published to any app store.

Flutter ordering app for an Egyptian patisserie, with an AI ordering assistant (Egyptian Arabic, function calling via a Supabase Edge Function).

## Status
- [x] Phase 0 — project setup: theme, Arabic (RTL, default) + English, bottom navigation, Supabase client
- [x] Phase 1 — database schema, RLS, seed data
- [x] Phase 2 — menu & product (home offers + featured, category filter, search, product options)
- [ ] Phase 3 — cart & checkout
- [ ] Phase 4 — auth, profile, orders (realtime)
- [ ] Phase 5 — branches map
- [ ] Phase 6 — AI assistant
- [ ] Phase 7 — voice + recommendations
- [ ] Phase 8 — polish & portfolio

## Run it
1. Copy `.env.example` to `.env` and fill in your Supabase URL and publishable key.
2. `flutter pub get`
3. `dart run build_runner build -d`
4. `flutter run`

> Keep the project in a folder whose path is plain ASCII. On Windows, Flutter's
> build tools fail to write into paths with Arabic characters.

## Database (Supabase)
Schema lives in `supabase/migrations/`, demo data in `supabase/seed.sql`.

- Catalog tables (`categories`, `products`, `product_options`, `branches`, `offers`) are public read-only.
- `profiles` is created automatically on sign-up; users read and update only their own row.
- Orders are created **only** through the `place_order` RPC, which prices every line from the
  catalog on the server. Clients cannot insert orders or change prices or totals.
- Users read only their own `orders` / `order_items`; status changes come from staff (service role).
- Catalog images live in the public `catalog` storage bucket; `image_url` columns hold paths
  relative to `IMAGE_BASE_URL`.

Apply to your own project with the Supabase CLI:
```powershell
npx supabase login
npx supabase link --project-ref <your-project-ref>
npx supabase db push
```
Then load the demo data (SQL editor, or psql with the connection string from the dashboard):
```powershell
psql "<connection-string>" -f supabase/seed.sql
```
Local development instead (needs Docker): `npx supabase start`, then `npx supabase db reset`
applies the migrations and the seed in one go.

## Tech
Flutter · Riverpod (codegen) · go_router · freezed · Supabase · flutter_map · speech_to_text
