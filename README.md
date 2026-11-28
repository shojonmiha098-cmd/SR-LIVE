# SR LIVE — Flutter starter

This is the first cross-platform UI starter for **SR LIVE** (Android + iOS).

## Included in this starter
- Original dark purple/cyan visual identity
- Home screen with live room previews and quick actions
- Group rooms screen
- Video calls screen
- Messages screen
- Profile screen
- Bottom navigation

## Important: what is not connected yet
This is a runnable UI prototype, not a production live-calling service. Real user accounts, OTP, chat delivery, live streaming, and audio/video calls need backend configuration and service credentials.

Suggested production architecture:
- Flutter app for Android and iOS
- Firebase Authentication (phone OTP), Firestore, Cloud Messaging
- LiveKit (or another WebRTC provider) for live rooms and group calls
- Secure backend to issue room tokens, enforce moderation, and protect credentials
- Admin dashboard, reporting/blocking, age-appropriate safety controls, and privacy policy

## Run locally
Install Flutter SDK, then from this folder:

```bash
flutter pub get
flutter run
```

For iOS builds, use macOS with Xcode. For Android builds, install Android Studio/Android SDK.

## Next required setup
1. Choose the app owner's support email and public contact details.
2. Create Firebase project and register Android/iOS bundle identifiers.
3. Create LiveKit project and configure a secure token endpoint on the backend.
4. Add sign-in, real-time chat, live room lifecycle, call invitations, and moderation.
5. Test on real devices before store submission.
