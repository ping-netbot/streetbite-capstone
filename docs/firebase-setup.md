# Firebase setup checklist

Short version of the section in `flutter_app/README.md`, in the order to do it.

| Step | Where | Done when |
| --- | --- | --- |
| 1. Create project `streetbite` | Firebase console | Project overview opens |
| 2. Add Android app `com.streetbite.streetbite` | Project settings -> Add app | `google-services.json` downloaded |
| 3. Place the file at `flutter_app/android/app/google-services.json` | local checkout | `flutter run` shows no guest card on the login screen |
| 4. Enable Email/Password | Authentication -> Sign-in method | Provider shows Enabled |
| 5. Create Firestore database | Firestore Database | Rules from the README published |
| 6. Build the release APK | `flutter build apk --release` | `app-release.apk` exists |
| 7. Upload to App Distribution with two testers | Release & App Distribution | Release listed, testers listed |
| 8. Screenshot the dashboard | - | `docs/screenshots/app-distribution.png` added |

`google-services.json` is git-ignored on purpose. Never commit it: it identifies your project.
