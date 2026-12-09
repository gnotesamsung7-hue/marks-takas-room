# 🗝️ Mark's Takas Room

An AR escape room for 1–4 phones. The camera recognises real things in a Filipino home (sofa, TV, mesa, ref, electric fan, rice cooker…) and puts clues on them. Three stages: **Easy – Ang Sala**, **Medium – Ang Kusina**, **Hard – Kwarto ni Lola**. Phones play together over the same Wi-Fi or the host phone's hotspot, with no internet.

📖 **How to play:** see [USER_GUIDE.md](USER_GUIDE.md)
🎨 **Pictures for the game:** see [ART_PROMPTS.md](ART_PROMPTS.md)
🛠️ **Decisions and status:** see [NOTES.md](NOTES.md)

**Download the latest app:**
https://github.com/gnotesamsung7-hue/marks-takas-room/releases/latest/download/marks-takas-room.apk

---

## First-time setup (about 15 minutes)

Nothing is installed on your laptop. GitHub builds the app for you.

### 1. Make the repo
1. Go to **github.com** and sign in as **gnotesamsung7-hue**.
2. Tap **+** (top right) → **New repository**.
3. Repository name: `marks-takas-room`. Choose **Public**. Tap **Create repository**.
4. Tap **uploading an existing file**.
5. Drag in **everything inside** the `marks-takas-room` folder from the zip (the folders `www`, `android`, `scripts`, `.github` and all the `.md` files).
   - The `.github` folder can be hidden on Windows. In File Explorer, tap **View → Show → Hidden items** first.
6. Tap **Commit changes**.

### 2. Make your signing key (one time only, forever)
The key proves new versions come from you. Without the same key, phones refuse to update.

Easiest way, no installs: use GitHub's own browser computer.
1. In your repo, tap the green **Code** button → **Codespaces** tab → **Create codespace on main**. Wait for it to open.
2. In the terminal at the bottom, paste this and press Enter (change `YourPassword123` to your own password):
   ```
   keytool -genkeypair -v -keystore takas.jks -alias takas -keyalg RSA -keysize 2048 -validity 10000 -storepass YourPassword123 -keypass YourPassword123 -dname "CN=Mark Dave"
   base64 -w0 takas.jks > takas.txt
   ```
3. In the file list on the left, right-click **takas.jks** → **Download**. Do the same for **takas.txt**.
4. Delete them from the codespace: `rm takas.jks takas.txt`. Then close the codespace and delete it from **github.com/codespaces**.

⚠️ **Keep a backup** of `takas.jks` and your password (for example in a private OneDrive folder and a USB stick). If you lose it, everyone has to uninstall the app (losing their taught camera items and sounds) to get updates.

### 3. Add the key to GitHub Secrets
1. In your repo, tap **Settings** → **Secrets and variables** → **Actions** → **New repository secret**.
2. Add these four, one at a time:

| Name | Value |
|---|---|
| `KEYSTORE_BASE64` | everything inside `takas.txt` |
| `KEYSTORE_PASSWORD` | your password |
| `KEY_ALIAS` | `takas` |
| `KEY_PASSWORD` | your password |

The key never goes in the repo. The repo is public.

### 4. Build the app
1. Tap the **Actions** tab. If asked, tap **I understand my workflows, go ahead and enable them**.
2. Tap **Build APK** → **Run workflow** → **Run workflow**.
3. Wait about 5–8 minutes until it shows a green ✓.
4. Tap **Releases** (right side of the repo home page). You will see `marks-takas-room.apk`.

From now on, every change you push to `main` builds and releases a new version by itself. The QR code always points to the newest one.

If you built once **before** adding the secrets, that test app used a temporary key. Uninstall it once before installing the real one.

### 5. Print the QR card
Open the app → **Share App** → **Print QR Card**.
Or open `www/qr-card.html` from the repo in a browser and print it on A6 (or A4, it prints at A6 size).

---

## Folder map
```
www/index.html        the game (one file)
www/qr-card.html      printable QR card
www/lib/              three.js, TensorFlow.js, QR tools (bundled so no internet is needed)
www/art/              your pictures (see ART_PROMPTS.md)
www/models/           smart-camera models, downloaded by GitHub at build time
android/              small Android app that shows the game
scripts/get-models.sh downloads the camera models during the build
.github/workflows/    the build recipe
```
