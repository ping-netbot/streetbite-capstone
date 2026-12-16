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

## Where to look first

| I want to... | Open |
| --- | --- |
| Read the app documentation, architecture and setup steps | [flutter_app/README.md](flutter_app/README.md) |
| Run the automation suite | [automation/README.md](automation/README.md) |
| Read the QA plan and results | [docs/qa/test-plan.md](docs/qa/test-plan.md) |

## Status

* Application code: complete, `flutter analyze` reports 0 errors.
* Firebase configuration, App Distribution to two testers and the on-device QA run are performed by the
  developer on their own Firebase project and physical device; the README documents each step and no
  credentials or distribution evidence are invented in this repository.
