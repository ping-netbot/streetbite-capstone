# StreetBite - Appium automation suite

Java + Appium + TestNG suite for the StreetBite APK. Every test class extends one shared `BaseTest`,
which owns the driver, the waits, the screenshot policy and the teardown.

## Layout

```
automation/
├── pom.xml
├── src/test/java/com/streetbite/automation/
│   ├── base/BaseTest.java        # driver setup, waits, screenshots, teardown
│   ├── utils/ConfigReader.java   # config.properties with -D overrides
│   ├── pages/LoginPage.java      # feature page objects
│   ├── pages/HomePage.java
│   └── tests/                    # LoginTests, HomeScrollTests, CartTests
├── src/test/resources/
│   ├── config.properties
│   └── testng.xml
└── screenshots/                  # written on every run
```

## The five required scenarios

| Scenario | Test |
| --- | --- |
| Valid login | `LoginTests.validLogin` |
| Invalid credentials | `LoginTests.invalidCredentials` |
| Empty fields | `LoginTests.emptyFields` |
| Home grid scroll | `HomeScrollTests.scrollMealsGrid` |
| Add to cart SnackBar | `CartTests.addMealShowsSnackBar` |

## Prerequisites

* JDK 11 or newer, Maven 3.8+
* Node.js, then `npm install -g appium` and `appium driver install uiautomator2`
* Android SDK with `adb` on the path, one emulator or a physical device with USB debugging
* The app installed on the device, with Firebase configured so login works

## Run

```bash
appium                       # terminal 1, leave it running on port 4723
adb devices                  # confirm the device id, then set device.name

cd automation
mvn test                                                     # emulator
mvn test -Ddevice.name=R58M1234567 -Dapp.path=/abs/app-release.apk   # physical device
```

Results land in `target/surefire-reports/`; screenshots land in `screenshots/`.

## Notes

* Locators use Flutter semantics: the app exposes widget labels as accessibility labels, so `byText`
  matches either the text or the content description.
* `no.reset=false` clears app data between tests. Set `-Dno.reset=true` when you want to keep the
  signed-in session and skip the login step.
* The three login scenarios plus the two home scenarios are the required set; add cases by extending
  `BaseTest` and a page object rather than duplicating driver code.
