# Tiny Trails · Level 1 (ages 2–3) · preview build

A one-stop playground for toddlers: 365 daily chapters on a trail map, a new week unlocking every 7 days,
voice-led activities, together time with a grown-up in every chapter, streaks, daily reminders and a progress board.

## Build the APK with Android Studio (easiest)
1. Install Node.js 24 or newer and Android Studio.
2. In this folder run: `npm install` and then `npx cap sync android`
3. Open the `android` folder in Android Studio, wait for Gradle to sync, then choose Build > Build APK(s).
   The APK appears in `android/app/build/outputs/apk/debug/`.

## Build from the command line
`./build_apk.sh` (downloads the Android SDK; needs internet access to Google's Android servers).

## Project layout
- `src/content.js` – the Level 1 curriculum engine: content banks, 12 monthly themes, 25 activity formats, the year plan
- `src/activities.js` – the activity screens (find it, bubble pop, sorting, peekaboo, tracing, painting, music, stories…)
- `src/main.js` – onboarding, trail map and weekly unlocking, chapter player, streaks, Explorers board, Grown-ups area
- `src/platform.js` – voice (Android text-to-speech), sound effects, daily reminder notification, back button
- `android/` – the Capacitor Android project (icon, splash, portrait lock, notification icon already set up)

Test tools: Grown-ups (answer the sum) > Test tools lets you jump days forward to see weeks unlock.
The other families on the Explorers board are sample data until accounts and a backend exist.
