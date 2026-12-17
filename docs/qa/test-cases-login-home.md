# StreetBite V1.0 - Manual test cases and execution log

Suites: `SUITE_LOGIN` (login and sign-up), `SUITE_HOME` (home screen).
Status values: **Pass**, **Fail**, **Blocked**, **Not run**.

> Execution note: the `Actual result` and `Status` columns are filled on the device run. This repository
> records the designed cases, their expected results and the run log structure; the device execution is
> performed by the developer on a physical Android phone (see `test-closure-summary.md`). Cases marked
> `Not run` have not been executed yet and are not reported as passing.

## SUITE_LOGIN

### GUI cases

| ID | Title | Steps | Expected result | Actual result | Status |
| --- | --- | --- | --- | --- | --- |
| TC_LOGIN_001 | Login screen layout | Launch app -> complete onboarding -> login screen | Logo, title, email field, password field, Log in button and "Sign up" link visible, nothing clipped at 360x640 dp | | Not run |
| TC_LOGIN_002 | Password masking | Type a password | Characters render as dots; the eye icon switches between masked and visible | | Not run |
| TC_LOGIN_003 | Arabic RTL layout | Tap the language toggle on the login screen | All labels switch to Arabic and the layout mirrors (fields right-aligned, icons on the right) | | Not run |
| TC_LOGIN_004 | Dark mode on login | Tap the theme toggle | Background, fields and button switch to the dark palette with readable contrast | | Not run |
| TC_LOGIN_005 | Sign-up screen layout | Tap "Sign up" | Full name, email, password, confirm password fields and the Sign up button visible | | Not run |
| TC_LOGIN_006 | Keyboard does not cover fields | Focus the password field | The form scrolls so the focused field and the button stay visible | | Not run |

### Positive cases

| ID | Title | Steps | Expected result | Actual result | Status |
| --- | --- | --- | --- | --- | --- |
| TC_LOGIN_007 | Valid login | Enter a registered email and correct password -> Log in | Home screen opens with the banner, hot offers and the meal grid | | Not run |
| TC_LOGIN_008 | Session persistence | Log in, kill the app, relaunch | Splash goes straight to Home; no credentials asked again | | Not run |
| TC_LOGIN_009 | Valid sign-up | Enter a capitalised name, a new email, matching 6+ character passwords -> Sign up | Account created, Home opens, the profile shows the name | | Not run |
| TC_LOGIN_010 | Logout | Profile -> Log out | Returns to the login screen; relaunching keeps the user signed out | | Not run |

### Negative cases

| ID | Title | Steps | Expected result | Actual result | Status |
| --- | --- | --- | --- | --- | --- |
| TC_LOGIN_011 | Empty fields | Tap Log in with both fields empty | "Enter your email" and "Enter your password" under the fields; no request sent | | Not run |
| TC_LOGIN_012 | Invalid email format | Enter `amr@` and a password -> Log in | "Enter a valid email address"; no request sent | | Not run |
| TC_LOGIN_013 | Short password | Enter a valid email and `123` -> Log in | "Use at least 6 characters" | | Not run |
| TC_LOGIN_014 | Wrong password | Valid email, wrong password -> Log in | SnackBar "Incorrect password. Please try again." and the user stays on login | | Not run |
| TC_LOGIN_015 | Unknown email | Unregistered email -> Log in | SnackBar "No account was found with this email." | | Not run |
| TC_LOGIN_016 | Duplicate email | Sign up with an email already registered | SnackBar "An account already exists with this email." | | Not run |
| TC_LOGIN_017 | Password mismatch | Sign up with two different passwords | "Passwords do not match" under the confirmation field | | Not run |
| TC_LOGIN_018 | Lowercase first letter | Sign up with `amr` as the name | "Start the name with a capital letter" | | Not run |
| TC_LOGIN_019 | No network on login | Airplane mode -> Log in | SnackBar "Check your connection and try again."; app does not crash | | Not run |

## SUITE_HOME

### GUI cases

| ID | Title | Steps | Expected result | Actual result | Status |
| --- | --- | --- | --- | --- | --- |
| TC_HOME_001 | Home layout, small screen | Open Home at 360x640 dp | Banner, hot offers row, section title and a two-column grid, no overflow banner | | Not run |
| TC_HOME_002 | Home layout, large screen | Open Home at 411x891 dp or on a tablet | Grid uses the wider layout (3 or 4 columns) and cards keep their aspect ratio | | Not run |
| TC_HOME_003 | Banner paging | Swipe the featured banner | Three pages page smoothly; the active dot widens | | Not run |
| TC_HOME_004 | Hot offers row | Look at the "Hot offers" section | Exactly five cards scroll horizontally | | Not run |
| TC_HOME_005 | Arabic Home | Toggle the language on Home | All labels, section titles and buttons are Arabic; the grid mirrors to RTL | | Not run |
| TC_HOME_006 | Dark mode Home | Toggle the theme on Home | Cards, text and the app bar switch to the dark palette; images stay clear | | Not run |
| TC_HOME_007 | Cart badge | Add two meals | The cart icon shows a badge with the total quantity | | Not run |

### Positive cases

| ID | Title | Steps | Expected result | Actual result | Status |
| --- | --- | --- | --- | --- | --- |
| TC_HOME_008 | Meals load from the API | Open Home with a connection | Grid fills with meal cards showing image, name, category and price | | Not run |
| TC_HOME_009 | Offline restore | Load Home once, go offline, relaunch | Grid shows the saved menu with the saved-menu notice | | Not run |
| TC_HOME_010 | Search | Type `chick` in the search field | Grid filters to matching meals and shows the results header | | Not run |
| TC_HOME_011 | Add to cart from the grid | Tap the add icon on a card | SnackBar with the meal name and the badge increases | | Not run |
| TC_HOME_012 | Meal details | Tap a meal card | Details open with image, name, category, origin and instructions | | Not run |
| TC_HOME_013 | Favourite from the grid | Tap the heart on a card | Heart fills, SnackBar confirms, the meal appears under Profile -> Favourites | | Not run |
| TC_HOME_014 | Pull to refresh | Pull down on Home | Spinner appears and the list reloads | | Not run |
| TC_HOME_015 | Theme survives restart | Toggle dark mode, kill and relaunch | App reopens in dark mode | | Not run |
| TC_HOME_016 | Language survives restart | Switch to Arabic, kill and relaunch | App reopens in Arabic with RTL layout | | Not run |

### Negative cases

| ID | Title | Steps | Expected result | Actual result | Status |
| --- | --- | --- | --- | --- | --- |
| TC_HOME_017 | No network, no cache | Clear app data, airplane mode, open Home | Friendly error view with a Retry button; no crash | | Not run |
| TC_HOME_018 | Search with no match | Search `zzzz` | No-results message | | Not run |
| TC_HOME_019 | Broken image | Open Home with an image URL blocked | Grey placeholder with a cutlery icon; the card still works | | Not run |
| TC_HOME_020 | Empty cart | Open the cart without adding anything | Empty-cart message with a Home button | | Not run |

### General mobile cases

| ID | Title | Steps | Expected result | Actual result | Status |
| --- | --- | --- | --- | --- | --- |
| TC_HOME_021 | Rotation | Rotate the device on Home and on details | Layout reflows without overflow; scroll position is kept | | Not run |
| TC_HOME_022 | Background and resume | Send the app to background for a minute, resume | Home is intact, no reload flicker, the session is kept | | Not run |
| TC_HOME_023 | Back navigation | From details and from cart, press back | Returns to Home with the cart intact | | Not run |
| TC_HOME_024 | Low battery mode | Enable battery saver, reopen the app | UI renders correctly, no missing text | | Not run |
