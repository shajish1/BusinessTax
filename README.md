# Amway Tax Tracker — Setup Guide

## Files in this package
- index.html        — The app
- manifest.json     — PWA config (needed for install)
- sw.js             — Offline support
- icon-192.png      — App icon
- icon-512.png      — App icon (large)
- supabase-setup.sql — Run this in Supabase SQL Editor
- README.md         — This file

---

## STEP 1: Host the app (free, 5 minutes)

The app must be hosted online to work as an installable PWA.
Easiest free option: GitHub Pages

1. Go to github.com → sign up free if needed
2. Click "+" → New repository → name it "amway-tax" → Public → Create
3. Click "uploading an existing file"
4. Drag ALL files from this folder into the uploader
5. Click "Commit changes"
6. Go to Settings → Pages → Source: "Deploy from branch" → Branch: main → Save
7. Your app URL will be: https://YOUR-USERNAME.github.io/amway-tax

---

## STEP 2: Set up Supabase (free)

1. Go to supabase.com → create free account
2. Click "New project" → give it a name → set a password → Create
3. Wait ~2 minutes for it to set up
4. Click "SQL Editor" in the left menu → "New query"
5. Copy everything from supabase-setup.sql and paste it → click "Run"
6. Go to "Project Settings" → "API"
7. Copy:
   - Project URL (looks like: https://xxxxx.supabase.co)
   - Anon/public key (long string starting with eyJ...)
8. Open your app → tap Settings → paste URL and key → tap "Connect & sync"

---

## STEP 3: Get the APK (Android)

Option A — Install as PWA from Chrome (easiest, no APK needed):
1. Open your GitHub Pages URL in Chrome on Android
2. Tap the 3-dot menu → "Add to Home screen"
3. Tap "Add" → it appears on your home screen like a real app
4. Opens full screen with no browser bar

Option B — Get a real APK file:
1. Go to pwabuilder.com on your computer
2. Enter your GitHub Pages URL
3. Click "Start" → wait for analysis
4. Click "Android" → "Generate Package"
5. Download the .apk file
6. Transfer to your Android phone
7. Enable "Install from unknown sources" in Android settings
8. Tap the .apk to install

Option C — iOS (iPhone):
1. Open your GitHub Pages URL in Safari
2. Tap the Share button (box with arrow)
3. Scroll down → "Add to Home Screen"
4. Tap "Add" — done

---

## Notes

- Data is saved in your browser (localStorage) + Supabase if connected
- The AI receipt scanning requires an internet connection
- All other features work offline once installed
- To use on multiple devices: connect the same Supabase account on each device
  and use the same Device ID (found in Settings)
