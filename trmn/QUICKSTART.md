# QUICK START - Desktop App

## Turn Your Task Tracker into a Desktop App in 3 Steps!'

### Step 1: Install Node.js

Download from: <https://nodejs.org/>
(Get the LTS version - just click and install)

### Step 2: Run the Build Script

**Windows:**

- Double-click `build.bat`
- Choose option 1 to test, or option 2 to build

**Mac/Linux:**

- Open Terminal in this folder
- Run: `./build.sh`
- Choose option 1 to test, or option 2 to build

### Step 3: Get Your App!'

After building, find your installer in the `dist` folder:

- Windows: `Task Tracker Setup.exe`
- Windows: `Task Tracker Setup.exe`
- Mac: `Task Tracker.dmg`
- Linux: `Task Tracker.AppImage`

---

## OR Do It Manually

```bash
# Install dependencies
npm install

# Test the app
npm start

# Build for your OS
npm run build-win    # Windows
npm run build-mac    # Mac
npm run build-linux  # Linux
```

---

## What You Get

✅ Standalone desktop app
✅ Works without internet
✅ Double-click to open
✅ Can share with anyone
✅ Professional installer

---

## File Size

The built app will be around 150-200 MB because it includes a full browser engine (Chromium). This is normal for Electron apps!

---
