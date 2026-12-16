# StreetBite V1.0 - Test Plan

| Item | Value |
| --- | --- |
| Product | StreetBite V1.0 (Flutter, Android) |
| Build under test | `1.0.0+1`, release APK |
| Test lead | Amr Elsherif |
| Device matrix | Physical Android phone (primary), Android emulator (secondary), two screen sizes (360x640 dp and 411x891 dp) |
| Environments | `prod-api` (TheMealDB over the internet) and `offline` (airplane mode, cached menu) |

## 1. Scope

In scope: splash and onboarding, sign-up and login validation, session persistence, home (banner, hot
offers, meal grid, search, theme toggle, language toggle), meal details, cart and order placement,
vendor map, profile (biometric gate, photo, device details, favourites, order history), offline menu
cache, English/Arabic and light/dark rendering.

Out of scope: the payment gateway behind `CardPayment` (demo authorisation only), Firebase console
administration, iOS.

## 2. Test types

| Type | What it covers |
| --- | --- |
| GUI | Layout, alignment, RTL mirroring, dark mode contrast, truncation at both screen sizes |
| Functional positive | Requirements that must work: login, sign-up, browse, add to cart, place order, favourite, photo, map |
| Functional negative | Empty fields, invalid email, short password, mismatched confirmation, wrong password, no network, empty cart, cancelled biometric |
| General mobile | Install/launch, rotation, background/foreground, back navigation, airplane mode, battery-saver redraw |
| Regression | Re-run the login and cart suites after any change to `AuthCubit`, `CartBloc` or the payment classes |

## 3. Entry criteria

* `flutter analyze` reports 0 errors and `flutter test` passes.
* APK installed on the test device with Firebase configured.
* Test data available: one existing account, one unused email for sign-up.

## 4. Exit criteria

* 100% of GUI, positive and negative cases for Login and Home executed.
* No open Critical or High defect; Medium defects documented with a workaround.
* At least 95% of planned cases Pass, 0 Blocked.
* Traceability matrix complete and the closure summary signed off.

## 5. Suspension and resumption

Suspend if the app cannot launch or the API is unreachable for more than one hour. Resume when a new
build is installed and the API responds.
