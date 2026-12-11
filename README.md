# Shop Catalog

An e-commerce product catalog app built with Flutter for the Flutter final project.

## App idea
Browse products from the public DummyJSON API, search them, filter by category,
view product details with an image gallery, and save favorites that persist
between app launches. First launch shows an onboarding flow, then a login screen.

## Screenshots
### Onboarding
<p>
  <img src="screenshots/onboarding_1.png" width="200">
  <img src="screenshots/onboarding_2.png" width="200">
  <img src="screenshots/onboarding_3.png" width="200">
</p>

### Login
<p>
  <img src="screenshots/login_1.png" width="200">
  <img src="screenshots/login_2.png" width="200">
</p>

### Home and Search
<p>
  <img src="screenshots/home.png" width="200">
  <img src="screenshots/search.png" width="200">
</p>

### Details and Favorites
<p>
  <img src="screenshots/details.png" width="200">
  <img src="screenshots/favorites.png" width="200">
</p>

### Error state with retry
<p>
  <img src="screenshots/error.png" width="200">
</p>

## Features
- Onboarding (3 pages) -> Login form with validation -> Home
- Route guard with go_router `redirect`: Home/Details/Favorites cannot be opened
  before onboarding is finished and the user is logged in
- Product grid with pagination (infinite scroll) and pull-to-refresh
- Debounced search and category filter
- Loading / error / empty states, with a Retry button (also for "load more")
- Product details with image gallery, Hero animation, discount and rating
- Favorites, session, onboarding flag and theme stored with `shared_preferences`
- Light / dark theme

## Packages
| Package | Why |
|---|---|
| flutter_riverpod | State management |
| go_router | Navigation, data passing (`extra`), route guard |
| dio | Networking (GET requests, `DioException` handling) |
| shared_preferences | Local storage |

## State management: Riverpod
- `Provider`: `dioProvider`, `apiServiceProvider`, `storageServiceProvider`
- `NotifierProvider`: `authProvider`, `onboardingProvider`, `themeModeProvider`,
  `favoritesProvider`, `selectedCategoryProvider`, `searchQueryProvider`, `productsProvider`
- `FutureProvider`: `categoriesProvider`

Flow: Widget -> `ref.read(notifier).method()` -> Notifier calls the service
(dio / shared_preferences) -> state changes -> widgets that `ref.watch` it rebuild.
Widgets never call the API directly. `productsProvider` watches the category and
search providers, so changing a filter reloads page one automatically.

## Folder structure
```
lib/
  main.dart
  router/      go_router config + route guard
  theme/       ThemeData (light / dark)
  models/      Product, ProductsResponse, ProductCategory, User
  services/    ApiService (dio), StorageService (shared_preferences)
  providers/   Riverpod providers
  screens/     onboarding, login, home, product details, favorites
  widgets/     small reusable widgets
  utils/       dio error handler, validators, formatters
assets/images/ logo + onboarding images
```

## Run
```
flutter pub get
flutter run
flutter build apk --release
```
Release APK: `build/app/outputs/flutter-apk/app-release.apk`

## Notes
- Login is a demo (no backend): any name, a valid email and a 6+ character password.
- Data source: https://dummyjson.com
