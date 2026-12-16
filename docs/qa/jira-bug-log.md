# StreetBite V1.0 - Jira bug log

Each failed manual case becomes one Jira bug. Project: `STREETBITE`, issue type `Bug`.

## Fields to set

| Jira field | Value |
| --- | --- |
| Summary | `<screen> - <what is wrong> (TC_xxx)` |
| Description | Steps to reproduce, expected, actual, build, device |
| Severity | Critical: unusable flow or data loss. High: main feature broken with no workaround. Medium: works with a workaround. Low: cosmetic |
| Priority | Blocker / High / Medium / Low, from severity and how visible the defect is to a tester |
| Labels | `manual-qa`, `sprint4` |
| Attachment | Screenshot, plus a recording for animation issues |
| Linked issue | The test case id in the description |

## Log

| Jira key | Linked case | Summary | Severity | Priority | Status | Fix build | Verified |
| --- | --- | --- | --- | --- | --- | --- | --- |
| _(one row per failed case)_ | | | | | | | |

## Triage rules

1. A Critical or High defect stops the release: fix, rebuild, re-run the failed case and the regression
   suite, then mark it Verified.
2. Medium defects ship with a documented workaround and a follow-up ticket.
3. Low defects are collected for the next sprint and do not block the capstone submission.
