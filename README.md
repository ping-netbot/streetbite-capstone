# StreetBite V1.0 - graduation capstone

StreetBite is a bilingual (English / Arabic) street-food discovery and ordering app built with Flutter:
Clean Architecture, BLoC/Cubit state management, GetIt dependency injection, Firebase Authentication and
Cloud Firestore, TheMealDB as the live menu API, Google Maps for vendors, and a complete QA cycle with a
manual test pack and an Appium automation suite.

```
streetbite-capstone/
├── flutter_app/     Flutter application (Clean Architecture, EN/AR, light/dark)
├── automation/      Appium + Java automation suite (BaseTest + five scenarios)
└── docs/qa/         Test plan, test cases, execution results, traceability, closure summary
```

## Brand and presentation

![StreetBite](flutter_app/assets/images/branding/streetbite_logo.png)

The mark is a rounded tile in the app's primary orange with a bite taken out of the top-right corner
and an amber crumb left behind. The wordmark keeps "Street" in ink and "Bite" in the primary colour.
The source files live in `flutter_app/assets/images/branding/` and are declared in `pubspec.yaml`;
colours, type and usage rules are in [docs/branding.md](docs/branding.md).

The capstone presentation covers the three parts the brief asks for: the development and planning
process, the app feature showcase, and the developer introduction. It is committed as an editable
`.pptx` with the exported PDF next to it in [docs/presentation/](docs/presentation/).

## Where to look first

| I want to... | Open |
| --- | --- |
| Read the app documentation, architecture and setup steps | [flutter_app/README.md](flutter_app/README.md) |
| Run the automation suite | [automation/README.md](automation/README.md) |
| Read the QA plan and results | [docs/qa/test-plan.md](docs/qa/test-plan.md) |
| See the logo, colours and type | [docs/branding.md](docs/branding.md) |
| Open the capstone presentation | [docs/presentation/streetbite-capstone-deck.pptx](docs/presentation/streetbite-capstone-deck.pptx) (PDF beside it) |

## Status

* Application code: complete, `flutter analyze` reports 0 errors.
* Firebase project created: console name `StreetBite`, project id `streetbite-8bc20`, Android app
  `com.streetbite.streetbite` registered, Email/Password sign-in enabled, on the free Spark plan. The
  generated `google-services.json` is committed at `flutter_app/android/app/google-services.json`.
* Cloud Firestore database `(default)` created in production mode in `me-central1` (Doha), with the
  per-user security rules from `flutter_app/README.md` published.
* Still open: App Distribution to two testers and the on-device QA run. Those need the developer's device
  and tester addresses, and no distribution evidence is invented in this repository.


