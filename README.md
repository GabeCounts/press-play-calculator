# Press Play – Pro Tools Start Time Calculator

A phone-friendly page for worship pastors in the booth that answers one question:
**"When do I press Play so this session ends at the time I choose?"**

1. **Session ends at:** tap the hour, AM or PM, and :18, :48 or Custom (any minute 00–59). Everything starts blank.
2. **Session duration:** minutes and seconds (whole numbers, seconds 0–59, total above zero).
3. **Press Play at:** updates as soon as both are valid, for example `4:12:25 PM`. If the start falls before midnight it says *the previous day* (or *N days earlier*).

The math is plain campus-local clock arithmetic: no time zones and no date handling, so daylight-saving changes can't shift the answer.

## Use it on an iPhone
Open the link in Safari, then **Share → Add to Home Screen**. It opens full-screen like an app, and after the first visit it keeps working with no signal. When the phone is online it picks up the newest version automatically.

## Files
| File | What it is |
|---|---|
| `index.html` | The whole calculator in one self-contained file (HTML, CSS, math and UI). It works even if this is the only file you have. |
| `sw.js`, `manifest.webmanifest`, `apple-touch-icon.png` | Offline support and the home-screen icon. Optional. |
| `tests.html` | Self-test: checks the math and drives the real page by clicking it. Serve the folder (`python3 -m http.server`) and open `tests.html`; the heading should say ALL PASSED. `tests.html?w=320` uses a narrow phone frame. |
| `deploy.sh` | Copies the public files to a folder for a simple static web server. |

## Verified cases
| End | Duration | Press Play at |
|---|---|---|
| 4:18 PM | 5:35 | 4:12:25 PM |
| 8:48 AM | 5:35 | 8:42:25 AM |
| 10:22 AM | 5:35 | 10:16:25 AM |
| 12:10 AM | 15:00 | 11:55:00 PM, the previous day |
