# Smart Profile Manager

## App Overview
Smart Profile Manager is a Flutter application that enables users to view, edit, and persist their profile information, including full name, email, phone number, and profile image. The app uses `SharedPreferences` for local data storage and features a clean, futuristic UI with a true dark theme to ensure a soothing user experience. It includes a splash screen, home screen with welcome message and profile management options, a profile details screen, and an edit profile form with validation.

## Instructions to Run
1. **Prerequisites**:
   - Flutter SDK: v3.8.0 or higher
   - Dart SDK: >=3.1.0 <4.0.0
   - Emulator/Device: Android/iOS (tested on `sdk gphone64 x86_64`)
2. **Setup**:
   ```bash
   flutter pub get
   flutter run

## Known Issues or Limitations
Some packages (e.g., meta, vector_math) have newer versions incompatible with current dependency constraints, but this does not affect app functionality.
The image picker may require gallery permissions on certain devices; error messages are displayed if access is denied.
Particle animations may cause slight performance delays on low-end devices.

## Additional Features
1. **Dark/Light Mode**: Toggleable theme using Provider, defaulting to a true dark theme with cyan and magenta accents for reduced eye strain.
2. **Hero Animations**: Smooth profile image transitions between Profile and Edit Profile screens.
3. **flutter_hooks**: Used for state management in Home and Edit Profile screens for cleaner code.


