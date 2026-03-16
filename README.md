# World Clock

A feature-rich Flutter application for tracking time across the globe. View multiple timezone clocks with analog and digital displays, compare meeting times, convert between timezones, and personalize the experience with themes and language preferences.

---

## Features

- **Multiple Timezone Clocks** -- Add and monitor clocks for cities around the world
- **Analog / Digital Toggle** -- Switch between classic analog and modern digital clock faces
- **Day / Night Indicator** -- Visual cue showing whether it is daytime or nighttime in each city
- **City Search** -- Quickly find any city or timezone with an incremental search
- **Favorites with Reorder** -- Pin your most-used timezones and drag to reorder them
- **Time Comparison** -- Side-by-side view of selected timezones for quick reference
- **Meeting Planner** -- Find overlapping working hours across multiple timezones
- **Timezone Converter** -- Convert a specific date and time from one timezone to another
- **Theme Customization** -- Light, dark, and system-adaptive themes
- **5 Languages** -- English, Arabic, Spanish, French, and Italian with full RTL support

---

## Architecture

The project follows **Clean Architecture** principles, separating concerns into three layers:

```
lib/
 |
 +-- core/                     # Shared utilities, theme, routing, l10n
 |
 +-- features/
      |
      +-- clock/
      |    +-- data/            # Repositories, data sources, DTOs
      |    +-- domain/          # Entities, repository contracts, use cases
      |    +-- presentation/    # Screens, widgets, providers (Riverpod)
      |
      +-- converter/
      |    +-- data/
      |    +-- domain/
      |    +-- presentation/
      |
      +-- favorites/
      |    +-- data/
      |    +-- domain/
      |    +-- presentation/
      |
      +-- settings/
           +-- data/
           +-- domain/
           +-- presentation/
```

**Data flow:**

```
 UI (Widgets)
      |
      v
 Providers (Riverpod)
      |
      v
 Use Cases / Domain
      |
      v
 Repositories (contracts in domain, implementations in data)
      |
      v
 Data Sources (API, SharedPreferences, timezone DB)
```

---

## Tech Stack

| Category          | Library / Tool        | Purpose                                  |
| ----------------- | --------------------- | ---------------------------------------- |
| Framework         | Flutter 3.27+         | Cross-platform UI toolkit                |
| State Management  | Riverpod              | Reactive, testable state management      |
| Code Generation   | Freezed               | Immutable models and union types          |
| Routing           | GoRouter              | Declarative, URL-based navigation        |
| Functional        | fpdart                | Functional programming primitives        |
| Persistence       | SharedPreferences     | Lightweight local key-value storage      |
| Timezone          | timezone              | IANA timezone database for Dart          |
| Typography        | google_fonts          | On-demand font loading from Google Fonts |
| Animation         | flutter_animate       | Composable, declarative animations       |

---

## Getting Started

### Prerequisites

- Flutter SDK 3.27 or later
- Dart SDK 3.6 or later

### Install and Run

```bash
# Install dependencies
flutter pub get

# Generate code (Freezed models, JSON serialization, etc.)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

---

## Testing

```bash
flutter test
```

---

## Screenshots

<!-- Add screenshots here -->

| Clock Screen | Converter | Settings |
| :----------: | :-------: | :------: |
| _coming soon_ | _coming soon_ | _coming soon_ |

---

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
