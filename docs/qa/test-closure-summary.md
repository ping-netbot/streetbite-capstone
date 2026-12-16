# StreetBite V1.0 - Test closure summary

Fill this in on the day of the device run; the structure and the metrics are fixed so numbers stay
comparable between runs.

## Run header

| Field | Value |
| --- | --- |
| Build | `1.0.0+1` release APK |
| Device | _(model, Android version, screen size)_ |
| Date | _(yyyy-mm-dd)_ |
| Tester | Amr Elsherif |
| Cycles executed | _(number)_ |

## Execution summary

| Suite | Planned | Executed | Pass | Fail | Blocked | Not run |
| --- | --- | --- | --- | --- | --- | --- |
| SUITE_LOGIN | 19 | | | | | |
| SUITE_HOME | 24 | | | | | |
| **Total** | **43** | | | | | |

Pass rate = Pass / Executed. Target: >= 95% with 0 Blocked.

## Automation summary

| Scenario | Class | Result |
| --- | --- | --- |
| Valid login | `LoginTests.validLogin` | |
| Invalid credentials | `LoginTests.invalidCredentials` | |
| Empty fields | `LoginTests.emptyFields` | |
| Home grid scroll | `HomeScrollTests.scrollMealsGrid` | |
| Add to cart SnackBar | `CartTests.addMealShowsSnackBar` | |

Run on the emulator and again on the physical device; attach screenshots from `automation/screenshots/`.

## Defects

| Severity | Open | Fixed and verified | Deferred |
| --- | --- | --- | --- |
| Critical | | | |
| High | | | |
| Medium | | | |
| Low | | | |

Every failed case has a matching row in `jira-bug-log.md` with severity, priority and a screenshot.

## Deviations from the plan

_(anything skipped, and why)_

## Sign-off

| Role | Name | Decision | Date |
| --- | --- | --- | --- |
| Test lead | Amr Elsherif | Exit criteria met / not met | |
