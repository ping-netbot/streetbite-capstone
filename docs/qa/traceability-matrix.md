# StreetBite V1.0 - Requirement traceability matrix

Every requirement from the capstone brief mapped to the manual cases and the automation that covers it.

| Req ID | Requirement (brief) | Manual cases | Automated | Evidence |
| --- | --- | --- | --- | --- |
| R-01 | Splash / onboarding with fade-in animation | TC_LOGIN_001 | - | `lib/presentation/screens/splash/splash_screen.dart`, `onboarding_screen.dart` |
| R-02 | Sign-up validation: capital first letter, email, 6+ char password, confirmation | TC_LOGIN_011, TC_LOGIN_012, TC_LOGIN_013, TC_LOGIN_017, TC_LOGIN_018 | `SignUpValidationTest` (unit) | `lib/core/utils/validators.dart` |
| R-03 | Firebase login with friendly errors | TC_LOGIN_007, TC_LOGIN_014, TC_LOGIN_015, TC_LOGIN_016 | `LoginTests.validLogin`, `invalidCredentials`, `emptyFields` | `lib/presentation/blocs/auth/*` |
| R-04 | Persisted authentication state | TC_LOGIN_008, TC_LOGIN_010 | - | `AuthCubit` subscribes to `authStateChanges()` |
| R-05 | Responsive layout with MediaQuery | TC_HOME_001, TC_HOME_002 | - | `_HomeScreenState._columns` |
| R-06 | PageView banner of featured meals | TC_HOME_003 | - | `widgets/featured_banner.dart` |
| R-07 | Dio menu with loading and friendly errors | TC_HOME_008, TC_HOME_017 | - | `data/datasources/meal_remote_data_source.dart` |
| R-08 | shared_preferences cache restored on restart | TC_HOME_009 | `MealCacheTest` (unit) | `data/datasources/meal_local_data_source.dart` |
| R-09 | Two-column grid with image, name, category, add to cart + SnackBar | TC_HOME_011 | `CartTests.addMealShowsSnackBar`, `HomeScrollTests.scrollGrid` | `widgets/meal_card.dart`, `CartBloc` |
| R-10 | Five hot offers and theme toggle | TC_HOME_004, TC_HOME_006, TC_HOME_015 | - | `widgets/hot_offers_list.dart`, `ThemeBloc` |
| R-11 | Factory pattern choosing remote or cached source | - | `MealRepositoryTest` (unit) | `data/datasources/meal_data_source_factory.dart` |
| R-12 | Meal details via navigation arguments | TC_HOME_012 | - | `core/routing/app_router.dart` |
| R-13 | Favourites saved to the user document | TC_HOME_013 | - | `data/datasources/favourites_remote_data_source.dart` |
| R-14 | Cart totals, remove, empty-cart feedback | TC_HOME_020, TC_HOME_007 | `CartTests.removeClearsLine` | `CartBloc`, `cart_screen.dart` |
| R-15 | Orders saved to Firestore and cart cleared | TC_HOME_023 (cart flow) | - | `place_order_usecase.dart`, `order_remote_data_source.dart` |
| R-16 | SOLID payment: cash and card behind one interface | - | `PaymentMethodTest` (unit) | `domain/services/payment/*` |
| R-17 | Vendor map with five cities and info windows | - | - | `vendor_map_screen.dart`, `vendor_local_data_source.dart` |
| R-18 | Biometric gate before the profile | TC_LOGIN_010 (profile entry) | - | `core/services/biometric_service.dart` |
| R-19 | Profile photo from the gallery stored in Firestore | - | - | `ProfileCubit.updatePhoto` |
| R-20 | Device details via device_info_plus | - | - | `core/services/device_info_service.dart` |
| R-21 | Live favourites and order history | TC_HOME_013 | - | `FavouritesCubit`, `OrdersCubit` |
| R-22 | Firestore service as a Singleton | - | - | `core/services/firestore_service.dart` |
| R-23 | Every string localised, EN/AR runtime toggle, no hard-coded UI text | TC_LOGIN_003, TC_HOME_005, TC_HOME_016 | - | `lib/l10n/app_en.arb`, `app_ar.arb` |
| R-24 | Release APK distributed to two testers | - | - | `flutter_app/README.md` (App Distribution) |
| R-25 | Clean Architecture with one class per file | - | - | `lib/` tree |
