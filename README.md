# Mini News Intelligence App

## Architecture & Decisions
- **Clean Architecture** (data / domain / presentation layers per feature)
- **newsapi.org** (top-headlines + everything endpoints)
- Pagination + Pull-to-Refresh + Infinite scroll
- Categories as tabs (business default)
- Full error handling & loading states
- Clean folder structure (scalable)

## How to run
1. Replace `YOUR_NEWS_API_KEY_HERE` in `core/constants/app_constants.dart`
2. `flutter pub get`
3. `flutter pub run build_runner build --delete-conflicting-outputs`
4. `flutter run`

All requirements fulfilled: Auth, News Feed, Search, Article Detail, Favorites, Clean UI, Error handling, etc.