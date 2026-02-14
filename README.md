# Dopamine War

A behavioral interception system designed to reduce social media addiction using friction, identity scoring, and gamified resistance.

## Architecture

This app is built with **Clean Architecture** and **Feature-First** organization.

```
lib/
├── core/                    # Shared infrastructure
│   ├── constants/          # App-wide constants
│   ├── theme/              # Dark minimalist theme
│   └── errors/             # Custom failures
│
├── features/
│   ├── gamification/       # XP, levels, stability system
│   │   ├── domain/        # Entities, use cases, repository interfaces
│   │   ├── data/          # Hive models, repository implementations
│   │   └── presentation/  # Riverpod providers, widgets
│   │
│   ├── interception/      # App detection & reflection system
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/  # Interception screen
│   │
│   └── home/              # Dashboard with stats
│       └── presentation/
│
└── main.dart              # App initialization (Hive, Riverpod)
```

## Tech Stack

- **Flutter** (latest stable)
- **Riverpod** 2.6+ for state management
- **Hive** for local storage
- **Clean Architecture** with domain/data/presentation layers

## Core Features

### 1. Interception System
When user opens addictive app:
- Reflection screen appears
- Forced 10-second minimum reflection time
- Minimum 10 characters of writing
- 3 choices: Resist (+10 XP), Replace (+15 XP), Continue (-5 XP, stability loss)

### 2. Gamification
- **XP System**: Extensible calculation with bonuses
- **Levels**: Wanderer → Seeker → Warrior → Guardian → Master → Ascended
- **Stability Bar**: 0-100%, decreases on failures
- **Level Downgrade Risk**: At low stability or 5+ consecutive failures

### 3. Identity Archetypes

| Level | XP Threshold | Identity |
|-------|-------------|----------|
| 1 | 0 | Wanderer |
| 2 | 100 | Seeker |
| 3 | 300 | Warrior |
| 4 | 700 | Guardian |
| 5 | 1500 | Master |
| 6 | 3000 | Ascended |

## Getting Started

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Generate Hive Adapters

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Run the App

```bash
flutter run
```

## Project Structure Highlights

### Domain Layer (Business Logic)
Pure Dart, no framework dependencies. Testable in isolation.

```dart
// Example: XP calculation use case
class CalculateXpGain {
  int execute({
    required UserChoice choice,
    required int consecutiveResists,
    bool isNighttime = false,
  }) {
    // Extensible logic with bonuses
  }
}
```

### Data Layer (Hive Persistence)
Clean separation between entities and models.

```dart
// Hive model with entity conversion
@HiveType(typeId: 0)
class PlayerProfileModel {
  PlayerProfile toEntity() { ... }
  factory PlayerProfileModel.fromEntity(PlayerProfile profile) { ... }
}
```

### Presentation Layer (Riverpod State)
StateNotifiers orchestrate use cases.

```dart
final playerProfileProvider = StateNotifierProvider<PlayerProfileNotifier, AsyncValue<PlayerProfile>>(...);
```

## XP Calculation Logic

Base XP is modified by:
- **Choice type**: Resist (10), Replace (15), Continue (-5)
- **Time of day**: +50% at night (22:00-06:00)
- **Streak bonus**: +20% per consecutive resist

```dart
int baseXp = choice == UserChoice.resist ? 10 : 15;
if (isNighttime) baseXp = (baseXp * 1.5).toInt();
if (consecutiveResists > 0) {
  baseXp += (baseXp * 0.2 * consecutiveResists).toInt();
}
```

## Android App Detection

See [ANDROID_APP_DETECTION.md](ANDROID_APP_DETECTION.md) for implementation guide.

**Recommended approach:** AccessibilityService for real-time app detection.

## Next Steps (V1.1+)

- [ ] Implement Android AccessibilityService
- [ ] Add app selection settings screen
- [ ] Stats & analytics dashboard
- [ ] Productive action suggestions
- [ ] Notifications for milestones
- [ ] Export data feature
- [ ] iOS support

## Design Philosophy

**Serious, not gamified fluff:**
- Dark minimalist UI
- No childish animations
- Focus on discipline and identity
- Real consequences (level downgrade)
- Friction-based behavioral change

This is a **tool for building discipline**, not a game.

## License

MIT
