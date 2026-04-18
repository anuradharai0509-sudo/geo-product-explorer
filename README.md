# Geo Product Explorer

A Flutter mobile application built for a technical assessment that demonstrates Google Authentication, real-time location tracking, and REST API integration.

## What This App Does

This app allows users to:
- Sign in with their Google account
- View their current location on the dashboard
- Browse products fetched from an online API
- Experience smooth loading states and error handling

## Tech Stack & Architecture

I've structured this project using a feature-based clean architecture approach. Here's how it's organized:

```
lib/
├── core/
│   ├── services/          # Core business logic
│   └── utils/             # Helper functions
├── features/
│   ├── auth/              # Authentication flow
│   ├── dashboard/         # Main screen
│   └── splash/            # Initial screen
└── main.dart
```

## State Management Choice

I went with **Riverpod** for this project. Here's why:

After working with Provider and BLoC in previous projects, I found Riverpod to be more intuitive for this use case. The main reasons:

1. It catches errors at compile time, which saved me debugging time
2. I can access providers without passing BuildContext everywhere
3. The code is cleaner and easier to test
4. It's actively maintained and recommended by the Flutter team

The learning curve was worth it - the app's state management is now straightforward and scalable.

## Dependencies

Here are the main packages I used:

**Authentication & Storage:**
- `firebase_core` & `firebase_auth` - For Google Sign-In
- `google_sign_in` - Google authentication UI
- `shared_preferences` - To persist login sessions

**Location Services:**
- `geolocator` - Gets GPS coordinates
- `geocoding` - Converts coordinates to readable addresses

**Networking:**
- `dio` - HTTP client with timeout support

**State Management:**
- `flutter_riverpod` - Reactive state management

**UI Enhancements:**
- `shimmer` - Loading skeleton animations
- `cached_network_image` - Image caching for better performance

## Setting Up Firebase

If you want to run this project, you'll need to set up your own Firebase project:

### 1. Create a Firebase Project
- Go to the Firebase Console
- Create a new project
- Add an Android app

### 2. Configure the Android App
- Package name: `com.anuradha.geoproductexplorer`
- Download the `google-services.json` file
- Place it in `android/app/`

### 3. Get Your SHA-1 Key (Important!)

This step is crucial for Google Sign-In to work:

```bash
cd android
gradlew signingReport
```

Look for the SHA-1 key in the output (it looks like `0C:C5:F8:77:33:AE:A6:21:...`)

### 4. Add SHA-1 to Firebase
- Go to Firebase Console → Project Settings
- Find your Android app
- Click "Add fingerprint"
- Paste your SHA-1 key
- Save

### 5. Enable Google Sign-In
- Firebase Console → Authentication
- Sign-in method tab
- Enable Google
- Add your support email

### 6. Download Updated Config
After adding the SHA-1, download a fresh `google-services.json` and replace the old one.

## Running the Project

### Prerequisites
- Flutter SDK (3.11.4 or higher)
- Android Studio or VS Code
- An Android device or emulator

### Steps

1. Clone this repository
```bash
git clone <repository-url>
cd geo_product_explorer
```

2. Install dependencies
```bash
flutter pub get
```

3. Make sure `google-services.json` is in `android/app/`

4. Run the app
```bash
flutter run
```

## Building the APK

For a debug build:
```bash
flutter build apk --debug
```

The APK will be at: `build/app/outputs/flutter-apk/app-debug.apk`

## Features Implemented

### Authentication
- Google Sign-In with Firebase
- Session persistence (stays logged in after app restart)
- Secure logout

### Dashboard
- User profile with name and photo
- Real-time GPS location
- Address display (City, Country format)
- Handles location permission scenarios gracefully

### Product Feed
- Fetches products from DummyJSON API
- Shows loading skeleton while fetching
- Displays products in a grid layout
- Handles empty states and errors
- Pull-to-refresh functionality

### Error Handling
The app handles various error scenarios:
- No internet connection
- API timeouts (10 second limit)
- Location permission denied
- Location services disabled

## Performance Considerations

I've implemented a few optimizations:
- Using `GridView.builder` for efficient list rendering
- Image caching with `cached_network_image`
- Proper timeout handling for API calls
- Session persistence to avoid unnecessary re-authentication

## Testing Notes

I've tested the app for:
- Login and logout flows
- Session persistence across app restarts
- Different location permission scenarios
- API success, error, and empty states
- Network connectivity issues

## Known Limitations

- The app currently only supports Android
- Location accuracy depends on device GPS
- Requires active internet connection for most features

## Project Notes

This project was built as part of a technical assessment. The focus was on demonstrating clean architecture, proper state management, and handling real-world scenarios like network errors and permission handling.

**Important:** The `google-services.json` file is not included in this repository for security reasons. You'll need to add your own Firebase configuration to run the project.

## Developer

Built as part of a Flutter developer assessment.

---

Feel free to reach out if you have questions about the implementation!
