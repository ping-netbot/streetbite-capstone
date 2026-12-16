# StreetBite V1.0

StreetBite is a bilingual (English / Arabic) street-food discovery and ordering app built with Flutter
for the Sprints graduation capstone. It browses a live menu from TheMealDB, keeps the menu available
offline, lets a signed-in user save favourites and place orders in Cloud Firestore, and ships with a
full QA cycle: manual test cases and an Appium automation suite.

| Area | What is implemented |
| --- | --- |
| Onboarding | Fade-in splash, three-page onboarding, first-run flag stored in `shared_preferences` |
| Authentication | Firebase email/password sign-in and sign-up, validated fields, friendly Firebase errors, session persisted across restarts |
| Home | Responsive grid (2/3/4 columns by width), featured `PageView` banner, five hot offers, live search, pull-to-refresh, offline menu notice |
| Menu | TheMealDB through Dio, cached in `shared_preferences` and restored on start, friendly loading and error states |
| Meal details | Image, category, origin, instructions, add to cart with SnackBar feedback, favourite toggle |
| Cart | Reactive totals, quantity stepper, remove, free delivery over EGP 200, cash or card selection, order written to Firestore and cart cleared |
| Vendor map | Full-screen Google Map, five hard-coded vendors in five cities, marker info window with name, cuisine and rating |
| Profile | Fingerprint gate (`local_auth`), photo from the gallery stored in Firestore, device details (`device_info_plus`), favourites and order history streamed live |
| Themes | Light and dark Material 3 themes with a runtime toggle |
| Languages | English and Arabic, runtime toggle, every visible string in ARB files, full RTL support |

## Architecture

Clean Architecture with three layers and a dependency rule that only points inwards:

```
presentation  ->  domain  <-  data
   (BLoC/Cubit)     (entities, repository contracts, use cases)   (Dio, Firestore, shared_preferences)
```

* **domain** has no Flutter, Dio or Firebase import. It owns the entities, the repository contracts and
  one class per use case.
* **data** implements those contracts. Models extend the entities and are the only place that knows a
  JSON key (`strMeal`) or a Firestore document shape.
* **presentation** holds one BLoC or Cubit per feature and one widget per file. Screens read state and
  dispatch events; they never call a data source.

### Design patterns and where they are used

| Pattern | Where | Why |
| --- | --- | --- |
| Builder | `lib/data/models/app_user_builder.dart` | The Firestore user document has optional fields (photo, member date); `build()` is the single place that validates the required ones. |
| Factory | `lib/data/datasources/meal_data_source_factory.dart` | `MealRepositoryImpl` asks the factory for the remote or the cached source instead of deciding itself, so a third source is a one-file change. |
| Singleton | `lib/core/services/firestore_service.dart`, `lib/core/network/dio_client.dart` | One Firestore handle and one HTTP client with one interceptor stack for the whole app. |
| Repository | `lib/domain/repositories/*` and `lib/data/repositories/*` | The presentation layer depends on a contract, so Firestore can be replaced without touching a screen. |
| Dependency injection | `lib/injection.dart` (GetIt) | Services, data sources, repositories and use cases are registered once in dependency order. |
| Strategy (SOLID) | `lib/domain/services/payment/*` | `PaymentMethod` is the abstraction; `CashPayment` and `CardPayment` implement it, so checkout is open for extension and closed for modification. |
| Observer | `flutter_bloc` | Screens rebuild from state, and Firestore streams feed the favourites and orders cubits. |

## Project structure

```
flutter_app/
├── lib/
│   ├── main.dart                  # Firebase bootstrap, DI, runApp
│   ├── app.dart                   # MaterialApp, themes, locales, bloc providers
│   ├── injection.dart             # GetIt registrations
│   ├── core/                      # constants, errors, network, services, theme, routing, utils
│   ├── data/
│   │   ├── datasources/           # Dio, Firestore and shared_preferences sources
│   │   ├── models/                # JSON / Firestore models (MealModel, AppUserModel, OrderModel)
│   │   └── repositories/          # implementations of the domain contracts
│   ├── domain/
│   │   ├── entities/              # Meal, AppUser, CartItem, Order, OrderItem, Vendor
│   │   ├── repositories/          # contracts
│   │   ├── services/payment/      # PaymentMethod, CashPayment, CardPayment
│   │   └── usecases/              # one class per use case
│   ├── presentation/
│   │   ├── blocs/                 # auth, meals, cart, theme, locale, favourites, orders, profile
│   │   ├── screens/               # splash, onboarding, auth, home, meal_details, cart, vendor_map, profile
│   │   └── widgets/               # reusable widgets
│   └── l10n/                      # app_en.arb, app_ar.arb (+ generated output)
├── android/                       # permissions, Maps key, conditional google-services plugin
├── test/                          # unit and bloc tests
└── pubspec.yaml
```

## Getting started

```bash
flutter --version          # built and checked with Flutter 3.50.3 / Dart 3.14.3
cd flutter_app
flutter pub get            # also generates the localisations
flutter analyze
flutter test
flutter run
```

`flutter gen-l10n` regenerates `lib/l10n/generated/` from the ARB files; that folder is git-ignored on
purpose because it is a build artefact.

## Firebase setup (required before accounts, favourites, orders and distribution work)

The repository ships **without** `google-services.json`: that file belongs to your own Firebase project
and must never be committed. Until it is in place the app still starts, the menu still loads, and the
login screen offers "Continue without an account", so the UI can be reviewed first.

1. Create a project in the Firebase console named `streetbite`.
2. Add an **Android** app with package name `com.streetbite.streetbite` (must match `applicationId` in
   `android/app/build.gradle.kts`).
3. Download `google-services.json` and place it at `flutter_app/android/app/google-services.json`.
   Gradle applies the Google services plugin only when that file exists, so no other edit is needed.
4. In **Authentication -> Sign-in method**, enable **Email/Password**.
5. In **Firestore Database**, create a database and publish these rules (each user reaches only their
   own document):

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
      match /favourites/{mealId} { allow read, write: if request.auth != null && request.auth.uid == uid; }
      match /orders/{orderId}    { allow read, write: if request.auth != null && request.auth.uid == uid; }
    }
  }
}
```

6. Rebuild with `flutter run`. The "Continue without an account" card disappears and sign-up works.

Firestore layout written by the app:

```
users/{uid}                     { uid, email, displayName, photoBase64, createdAt, updatedAt }
users/{uid}/favourites/{mealId} { id, name, category, area, thumbnailUrl, instructions, savedAt }
users/{uid}/orders/{orderId}    { items[], subtotal, deliveryFee, total, paymentMethodId, placedAt, createdAt }
```

## Beta distribution with Firebase App Distribution

The APK upload and the tester list belong to your Firebase project, so this section is the exact
procedure to run once the setup above is done.

1. In the Firebase console open **Release & App Distribution** and click **Get started**.
2. Build a release APK: `flutter build apk --release` (output
   `build/app/outputs/flutter-apk/app-release.apk`).
3. Upload that APK in **App Distribution -> Releases -> Upload**, add release notes
   ("StreetBite V1.0 - graduation capstone beta") and add at least two tester email addresses.
4. Distribute, then open **Testers & Groups** and screenshot the dashboard showing the release and the
   two testers.
5. Save that screenshot as `docs/screenshots/app-distribution.png` and link it from this README.

Same result from the command line (needs the Firebase CLI and `firebase login`):

```bash
firebase appdistribution:distribute build/app/outputs/flutter-apk/app-release.apk \
  --app <YOUR_FIREBASE_APP_ID> \
  --groups "testers" \
  --release-notes "StreetBite V1.0 - graduation capstone beta"
```

No distribution has been performed from this repository: the upload needs the account that owns the
Firebase project.

## Vendor map key

The map screen uses `google_maps_flutter`. Replace `YOUR_GOOGLE_MAPS_API_KEY` in
`android/app/src/main/AndroidManifest.xml` with a key from the Google Cloud console that has
**Maps SDK for Android** enabled and is restricted to the app package name and SHA-1. Without a key the
screen still opens; the tiles stay blank.

## Prices

TheMealDB has no price field, so StreetBite prices each meal from its category in
`lib/core/constants/menu_prices.dart` (for example Beef 120, Dessert 45, fallback 60). The cart, the order
and the receipt all read that one table, so the numbers always agree.

## Tests

```bash
flutter analyze          # 0 errors
flutter test             # validators and cart bloc
cd ../automation         # Appium + Java suite, see automation/README.md
```

## Manual QA artefacts

The full cycle lives in `../docs/qa/`: test plan, GUI/positive/negative/general cases with ids, execution
results, Jira bug log, traceability matrix and the test closure summary.

## Known limitations

* Card payment uses `CardPayment` with an authorisation callback; this build wires a callback that
  approves the amount so the order flow can be demonstrated. Replace it with the real gateway call
  (Paymob, Stripe, ...) before taking money. Cash on delivery needs no gateway.
* The Gradle wrapper JAR is a binary and is not stored in this repository; running
  `flutter create --platforms=android .` inside `flutter_app` restores it if a checkout lacks it.
* Guest mode exists so the UI can be reviewed before Firebase is configured; favourites, orders and the
  profile need a real account.
