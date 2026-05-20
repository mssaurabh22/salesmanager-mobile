# Sales Manager Flutter App

## Overview
This is a Flutter mobile client scaffold for the Sales Manager CRM backend.

It targets:
- Android
- iOS

The app now uses:
- `flutter_riverpod` for state management
- `dio` for API communication
- the actual Java Spring Boot APIs implemented in this repository

## Included Structure
- role-aware login flow
- employee dashboard
- owner dashboard
- create lead
- create activity
- today follow-ups
- missed follow-ups
- lead timeline
- lead reassignment
- reports

## Backend Alignment
The app structure maps to the backend modules in this repository:
- authentication
- lead
- activity
- follow-up
- timeline
- dashboard
- report

## Important Notes
- Flutter SDK is not installed in this environment, so this project was scaffolded/refactored manually and not executed here.
- The repositories are now configured to call the real backend APIs and surface real errors instead of using dummy fallback data.
- Login decodes the JWT access token to derive `userId`, `email`, and `role`.
- Session state is managed through Riverpod and stored with `shared_preferences`.
- Default backend base URL is:

```text
http://10.0.2.2:8081
```

For iOS simulator or physical devices, this should be adjusted.

## Suggested Next Steps
1. Open `flutter_app` in VS Code or Android Studio.
2. Run `flutter pub get`.
3. Add platform folders using `flutter create .` if you want Flutter to generate native wrappers.
4. Run the Spring Boot backend on port `8081`.
5. Adjust `lib/src/core/constants/api_constants.dart` for physical devices or iOS simulator if needed.
6. Add push notifications when backend support is ready.
