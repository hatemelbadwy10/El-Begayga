# El Begayga

Flutter gym tracker app.

## Firebase Distribution

Use this when you want to send Android and iPhone test builds through Firebase App Distribution.

1. Install and login to Firebase CLI:

```sh
npm install -g firebase-tools
firebase login
```

2. Create apps in Firebase:

```text
iOS bundle id:
com.hatemelbadwy.gymCycle

Android package name:
com.hatemelbadwy.gym_cycle
```

3. Copy the env example and fill in the real Firebase App IDs:

```sh
cp scripts/firebase_distribution.env.example scripts/firebase_distribution.env
```

4. Build and upload both apps:

```sh
./scripts/distribute_firebase.sh
```

Notes:
- iPhone testers still need a valid iOS signing/provisioning setup for their devices unless you distribute through TestFlight/App Store.
- The default Firebase iOS export file is `ios/FirebaseExportOptions.plist` with `method=development`.
- For friends' iPhones, use an Apple Developer account with registered device UDIDs and change the export method to `ad-hoc`.
- To upload only one platform, set `DISTRIBUTE_PLATFORMS=android` or `DISTRIBUTE_PLATFORMS=ios`.
