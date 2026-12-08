# سكّر — Sukkar

**Sukkar** is a Flutter ordering app for an Egyptian patisserie. Customers browse the menu,
order for delivery or pickup, follow their order live, find the nearest branch, and order
by chatting (or talking) to an AI assistant in Egyptian Arabic. Arabic (RTL) is the default
language; English is fully supported. Light and dark themes.

<p align="center">
  <img src="assets/images/sukkar_mark.png" width="160" alt="Sukkar logo">
</p>

## Screenshots

![Sukkar — light](docs/screenshots/sukkar-light.jpg)
![Sukkar — dark](docs/screenshots/sukkar-dark.jpg)

<details>
<summary>All screens, one by one</summary>

**Light**

| Sign up / Sign in | Home | Cakes | Product | Cart | Checkout | Confirm |
|---|---|---|---|---|---|---|
| <img src="docs/screenshots/iphone/light-00-auth.jpg" width="130"> | <img src="docs/screenshots/iphone/light-01-home.jpg" width="130"> | <img src="docs/screenshots/iphone/light-02-cakes.jpg" width="130"> | <img src="docs/screenshots/iphone/light-03-product.jpg" width="130"> | <img src="docs/screenshots/iphone/light-04-cart.jpg" width="130"> | <img src="docs/screenshots/iphone/light-05-checkout.jpg" width="130"> | <img src="docs/screenshots/iphone/light-06-confirm.jpg" width="130"> |

| Order placed | Live tracking | My orders | Branches map | Assistant | Follow-up |
|---|---|---|---|---|---|
| <img src="docs/screenshots/iphone/light-07-success.jpg" width="130"> | <img src="docs/screenshots/iphone/light-08-tracking.jpg" width="130"> | <img src="docs/screenshots/iphone/light-09-orders.jpg" width="130"> | <img src="docs/screenshots/iphone/light-10-map.jpg" width="130"> | <img src="docs/screenshots/iphone/light-11-assistant.jpg" width="130"> | <img src="docs/screenshots/iphone/light-12-assistant-follow-up.jpg" width="130"> |

**Dark**

| Sign up / Sign in | Home | Cakes | Product | Cart | Checkout | Confirm |
|---|---|---|---|---|---|---|
| <img src="docs/screenshots/iphone/dark-00-auth.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-01-home.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-02-cakes.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-03-product.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-04-cart.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-05-checkout.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-06-confirm.jpg" width="130"> |

| Order placed | Live tracking | My orders | Branches map | Assistant | Follow-up |
|---|---|---|---|---|---|
| <img src="docs/screenshots/iphone/dark-07-success.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-08-tracking.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-09-orders.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-10-map.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-11-assistant.jpg" width="130"> | <img src="docs/screenshots/iphone/dark-12-assistant-follow-up.jpg" width="130"> |

</details>

All screens in one file, full quality, tap any phone to enlarge:
[`docs/showcase/sukkar-screens.html`](docs/showcase/sukkar-screens.html) (download and open it in a browser).

Real screenshots from the app on an Android phone, resized to iPhone proportions
(`tool/iphone_shots.py`) and framed in `docs/design/showcase.html` (`python tool/showcase.py`,
then render with headless Chrome).

## Features

- **Menu** — 5 categories, 61 products with photos, sizes / weights / cup options and EGP prices
  (`120 ج.م` / `EGP 120`), forgiving Arabic search (كنافه finds كنافة).
- **Cart & checkout** — persisted cart, delivery or pickup, branch picker (list or map),
  saved default address, cash payment. Orders are priced **on the server**.
- **Accounts** — email sign-up with a confirmation link that opens the app
  (`elabdconcept://auth-callback`), profile (name, phone, default address).
- **Orders** — history and a live status timeline over Supabase Realtime
  (received → preparing → on the way / ready → delivered).
- **Branches map** — OpenStreetMap tiles (inverted in dark mode), nearest branch from the phone's
  location, open-now, call and directions.
- **AI assistant** — chat in Egyptian Arabic; it searches the real menu, recommends with product
  cards, and adds to the cart as undoable chips. **Hold-to-talk** voice input.
- **Picked for you** — Home row chosen from the customer's order history and the current
  occasion (Ramadan / Eid from the Hijri calendar, Valentine's, Mother's Day, New Year, summer,
  winter), with a short reason under each item.
- **Polish** — animated logo splash, hero photo transitions, offers carousel, illustrated empty
  states, About screen.

## Architecture

```mermaid
flowchart LR
  subgraph App["Flutter app"]
    UI["Screens & widgets"] --> P["Riverpod providers"]
    P --> R["Repositories (interfaces in domain/)"]
  end

  R -->|"PostgREST · RLS"| DB[("Postgres")]
  R -->|"RPC place_order"| DB
  R -->|"Realtime: orders"| RT["Realtime"]
  R -->|"Auth"| AUTH["Supabase Auth"]
  R -->|"invoke"| EF1["Edge Function<br/>ai-assistant"]
  R -->|"invoke"| EF2["Edge Function<br/>recommendations"]

  EF1 -->|"tools: search_menu, add_to_cart,<br/>show_products, get_branches, get_offers"| DB
  EF2 -->|"order history + menu"| DB
  EF1 -->|"function calling"| GEM["Google Gemini"]
  EF2 -->|"JSON picks"| GEM

  subgraph Supabase
    DB
    RT
    AUTH
    EF1
    EF2
  end
```

Feature-first layout — each feature has `data/` (Supabase repositories, DTOs), `domain/`
(entities, repository interfaces) and `presentation/` (screens, widgets, providers). Widgets talk
to providers, providers to repositories; no business logic in widgets.

```
lib/
  app/        app widget, router (auth gate + splash), theme tokens, locale
  core/       Supabase client, storage, shared widgets, utils
  features/   splash · auth · menu · product · cart · checkout · orders · branches
              offers · ai_assistant · recommendations · profile · about · home
  l10n/       app_ar.arb (template), app_en.arb
supabase/
  migrations/ schema, RLS, place_order, search_menu, data
  functions/  ai-assistant, recommendations
  seed.sql    catalog, options, branches, offers
```

## Tech stack

| Area | Choice |
|---|---|
| App | Flutter (Material 3), Dart 3 |
| State | Riverpod 3 with code generation |
| Routing | go_router (StatefulShellRoute, auth redirect) |
| Models | freezed + json_serializable |
| Backend | Supabase — Postgres + RLS, Auth, Realtime, Storage, Edge Functions (Deno) |
| AI | Google Gemini via Edge Functions (key only in Supabase secrets) |
| Maps & location | flutter_map, OpenStreetMap tiles, geolocator |
| Voice | speech_to_text (Arabic, Egypt when available) |
| i18n | flutter_localizations + ARB, RTL everywhere |

## Security model

- Catalog tables are public **read-only**; nothing in the app can write to them.
- Orders are created only through the `place_order` RPC (security definer), which validates
  every line and **prices it from the catalog** — the client sends ids and quantities only.
- Users can read only their own profile, orders and order items (RLS); order status changes come
  from staff with the service role.
- The LLM key never ships in the app. Both Edge Functions require a signed-in user, read the
  catalog as that user, and only return product ids that exist on the menu.

## AI assistant design

`supabase/functions/ai-assistant` runs a short tool loop with Gemini function calling:

| Tool | What it does |
|---|---|
| `search_menu(query?, max_price?, category?)` | SQL `search_menu()` with Arabic normalisation (أ/إ/آ → ا, ة → ه, ى → ي, no harakat) |
| `add_to_cart(product_id, option_id?, qty)` | validates the product/option and returns a cart action; asks for an option when one is needed |
| `show_products(product_ids)` | product cards in the chat (only ids the search returned) |
| `get_branches()` | branches, nearest first when the app sends a location |
| `get_offers()` | current offers and their products |

The system prompt keeps it to the menu, in friendly Egyptian Arabic, plain text, and never
inventing products or prices. The app applies cart actions locally as chips with **undo**, and
tells the model about undone items on the next turn. A second free model is tried when the first
is rate-limited.

`supabase/functions/recommendations` asks Gemini for six picks with reasons (JSON), validates every
id against the menu, and falls back to a rule-based scorer so Home always has picks. The app caches
them per user per day.

## Run it

1. Copy `.env.example` to `.env` and set `SUPABASE_URL` and `SUPABASE_ANON_KEY` (publishable key).
2. `flutter pub get`
3. `dart run build_runner build -d`
4. `flutter run` (Android: a release build — `flutter build apk --release` — is the smooth one)

> Keep the project in a folder whose path is plain ASCII. On Windows, Flutter's build tools
> fail in paths with Arabic characters.

### Supabase setup

```powershell
npx supabase login
npx supabase link --project-ref <your-project-ref>
npx supabase db push
```

Load the demo data (SQL editor, or psql with the dashboard connection string):

```powershell
psql "<connection-string>" -f supabase/seed.sql
```

Deploy the Edge Functions and set the Gemini key (from aistudio.google.com) as a secret:

```powershell
npx supabase functions deploy ai-assistant
npx supabase functions deploy recommendations
npx supabase secrets set GEMINI_API_KEY=<your-key>
```

Optional secrets: `GEMINI_MODEL`, `GEMINI_FALLBACK_MODEL`, `GEMINI_RECS_MODEL`.

In **Auth → URL Configuration → Redirect URLs** add `elabdconcept://auth-callback` so email
confirmation links open the app.

## Tests

```powershell
flutter analyze
flutter test
```

Widget and unit tests run the real app against in-memory fakes (auth, menu, cart, checkout,
orders with a fake realtime stream, branches with a fake location, the assistant, voice input and
recommendations).

## Credits

Food photos from [Unsplash](https://unsplash.com/license) · map data and tiles © OpenStreetMap contributors · assistant by Google Gemini.
