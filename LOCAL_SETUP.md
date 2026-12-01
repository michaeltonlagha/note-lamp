# Running NoteLamp on Your Local Machine

This guide covers three ways to run the app locally. Pick the one that matches what you have installed — each section is independent.

---

## Prerequisites (all setups)

1. **Node.js 18 or newer** — download from [nodejs.org](https://nodejs.org) (the LTS version is fine). Verify it's installed:

   ```bash
   node -v
   npm -v
   ```

2. **The project source code** — download or copy the project folder to your machine.

3. **Environment variables** — the project root contains a `.env` file with these keys:

   ```
   VITE_SUPABASE_URL=...
   VITE_SUPABASE_ANON_KEY=...
   ```

   If the `.env` file is missing (it's usually excluded from downloads), create one in the project root with those two keys. You can find the values in your Supabase dashboard under **Project Settings → API** (use the Project URL and the `anon` public key).

---

## Option 1: Visual Studio Code (quickest)

Best if you want to run the app in a browser right away.

1. Install [Visual Studio Code](https://code.visualstudio.com).
2. Open the project folder: **File → Open Folder…**
3. Open the built-in terminal (**Terminal → New Terminal**) and run:

   ```bash
   npm install
   npm run dev
   ```

4. Vite prints a local address, usually `http://localhost:5173`. Ctrl+click it (or open it in your browser).
5. Optional VS Code extensions that help:
   - **ESLint** (`dbaeumer.vscode-eslint`) — inline error checking
   - **Prettier** (`esbenp.prettier-vscode`) — code formatting

To stop the server, click into the terminal and press `Ctrl+C`.

> Note: running in a browser is the full app experience — the Android Studio and Xcode options below simply wrap this same app so it can be installed on a phone.

---

## Option 2: Android Studio (run on Android)

The app is a web app, so it's wrapped with **Capacitor** to run as an Android app.

1. Install **Android Studio** from [developer.android.com/studio](https://developer.android.com/studio). During setup, accept the default Android SDK installation.
2. Install JDK 17 (Android Studio bundles one; standalone installs also work).
3. From the project root, install dependencies and Capacitor:

   ```bash
   npm install
   npm install @capacitor/core @capacitor/cli @capacitor/android
   npx cap init "NoteLamp" "com.notelamp.app" --web-dir=dist
   ```

4. Build the web app and add the Android project:

   ```bash
   npm run build
   npx cap add android
   ```

5. Open the Android project in Android Studio:

   ```bash
   npx cap open android
   ```

6. In Android Studio, pick a device or emulator from the device dropdown (top toolbar) and press **Run ▶**.
   - No device yet? **Device Manager → Create Device**, choose a recent Pixel and a system image, then launch it.

### Subsequent runs

After changing the web code, rebuild and sync:

```bash
npm run build
npx cap sync android
```

Then press **Run ▶** in Android Studio again.

### Notes for Android

- **Microphone (voice memos in reading rooms):** open `android/app/src/main/AndroidManifest.xml` and add inside the `<manifest>` element:

  ```xml
  <uses-permission android:name="android.permission.RECORD_AUDIO" />
  ```

- **Camera/gallery (post screenshots):** most image pickers work without extra permissions. If you hit permission errors, add:

  ```xml
  <uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />
  ```

---

## Option 3: Xcode (run on iPhone/iPad, macOS only)

Requires a Mac with macOS and Xcode installed.

1. Install **Xcode** from the Mac App Store. After first launch, accept the license and let it install extra components.
2. Install the Xcode command-line tools:

   ```bash
   xcode-select --install
   ```

3. From the project root, install dependencies and Capacitor:

   ```bash
   npm install
   npm install @capacitor/core @capacitor/cli @capacitor/ios
   npx cap init "NoteLamp" "com.notelamp.app" --web-dir=dist
   ```

4. Build the web app and add the iOS project:

   ```bash
   npm run build
   npx cap add ios
   ```

5. Open the iOS project in Xcode:

   ```bash
   npx cap open ios
   ```

6. In Xcode:
   - Select the **App** target → **Signing & Capabilities** → choose your development team (a free Apple ID works for running on your own device).
   - Pick a simulator (e.g. iPhone 15) or your connected iPhone from the device dropdown.
   - Press **Run ▶** (Cmd+R).

### Subsequent runs

After changing the web code:

```bash
npm run build
npx cap sync ios
```

Then press **Run ▶** in Xcode again.

### Notes for iOS

- **Microphone (voice memos):** in Xcode, open `Info.plist` and add:

  | Key | Value |
  |---|---|
  | `NSMicrophoneUsageDescription` | Used to record voice memos for reading room discussions |

  Without this, the app crashes when the record button is tapped.

- **Running on a physical iPhone:** connect via cable, trust the computer on the phone, and in **Settings → General → VPN & Device Management** trust your developer certificate.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `npm run dev` says command not found | Run `npm install` first; confirm Node.js is on your PATH |
| Blank screen after opening the app | Check the browser console — usually a missing/incorrect `.env` file |
| Login or data loading fails | Verify `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` are correct and restart the dev server after editing `.env` |
| `npx cap add android` fails | Make sure `npm run build` succeeded and `dist/` exists |
| Emulator won't start in Android Studio | Open **SDK Manager**, install a recent "Google APIs" system image |
| Xcode "no signing certificate" | In **Signing & Capabilities**, select your personal team; free accounts can run on their own devices |
