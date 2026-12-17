# StreetBite V1.0 - graduation capstone

StreetBite is a bilingual (English / Arabic) street-food discovery and ordering app built with Flutter:
Clean Architecture, BLoC/Cubit state management, GetIt dependency injection, Firebase Authentication and
Cloud Firestore, TheMealDB as the live menu API, Google Maps for vendors, and a complete QA cycle with a
manual test pack and an Appium automation suite.

```
streetbite-capstone/
Ã¢ÂÂÃ¢ÂÂÃ¢ÂÂ flutter_app/     Flutter application (Clean Architecture, EN/AR, light/dark)
Ã¢ÂÂÃ¢ÂÂÃ¢ÂÂ automation/      Appium + Java automation suite (BaseTest + five scenarios)
Ã¢ÂÂÃ¢ÂÂÃ¢ÂÂ docs/qa/         Test plan, test cases, execution results, traceability, closure summary
```

## Where to look first

| I want to... | Open |
| --- | --- |
| Read the app documentation, architecture and setup steps | [flutter_app/README.md](flutter_app/README.md) |
| Run the automation suite | [automation/README.md](automation/README.md) |
| Read the QA plan and results | [docs/qa/test-plan.md](docs/qa/test-plan.md) |

## Status

* Application code: complete, `flutter analyze` reports 0 errors.
* Firebase project created: console name `StreetBite`, project id `streetbite-8bc20`, Android app
  `com.streetbite.streetbite` registered, Email/Password sign-in enabled, on the free Spark plan. The
  generated `google-services.json` is committed at `flutter_app/android/app/google-services.json`.
* Cloud Firestore database `(default)` created in production mode in `me-central1` (Doha), with the
  per-user security rules from `flutter_app/README.md` published.
* Still open: App Distribution to two testers and the on-device QA run. Those need the developer's device
  and tester addresses, and no distribution evidence is invented in this repository.


