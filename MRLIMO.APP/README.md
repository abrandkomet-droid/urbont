# Mr&Ms Limo Mobile App

**Premium chauffeurs. Zero language barriers.**

A production-grade Flutter mobile application for Mr&Ms Limo, a premium chauffeur service that bridges the language gap between English-speaking passengers and Spanish-speaking drivers through advanced translation features.

---

## 🎯 Overview

Mr&Ms Limo is a dual-role mobile app (Passenger + Driver) with:
- **Premium UX**: Executive look and feel with Helvetica/Museo Moderno typography
- **Translation Layer**: Auto-translated chat, voice messages, and real-time Interpreter Mode
- **Loyalty System**: Token-based rewards for rides and referrals
- **Driver Gamification**: XP levels, academy modules, membership tiers
- **Safety Features**: SOS, trusted contacts, real-time tracking

---

## ✨ Key Features

### Passenger App
- **Smart Booking**: Multi-step booking with location autocomplete, scheduling, amenities
- **Token Rewards**: Earn tokens per ride, redeem for discounts
- **Favorites**: Save preferred drivers
- **Interpreter Mode**: Real-time translation during rides
- **Support**: In-app tickets, FAQ, contact support

### Driver App
- **Online Toggle**: Go online/offline with selfie verification
- **Ride Management**: Accept/decline requests, track active rides
- **Earnings Dashboard**: Real-time earnings, payout history
- **Academy**: Training modules with XP rewards
- **Membership Tiers**: Free, Basic, Premium, Elite plans

### Shared Features
- **Auto-Translated Chat**: Messages translated in real-time
- **Voice Messages**: Transcribed and translated
- **SOS**: Emergency button with location sharing
- **Multi-language**: English/Spanish support

---

## 🛠 Technology Stack

- **Framework**: Flutter 3.x (Dart)
- **State Management**: Riverpod
- **Navigation**: Go Router
- **Backend**: Supabase (PostgreSQL, Auth, Storage, Realtime)
- **Maps**: Google Maps Flutter
- **Testing**: flutter_test, integration_test, Patrol

---

## 🎨 Brand Identity

### Colors
- **Primary Navy**: `#0A2140`
- **Accent Blue**: `#1F6FEB`
- **Background**: `#FFFFFF`
- **Surface**: `#F4F5F7`
- **Text Primary**: `#111827`

### Typography
- **Helvetica**: Primary UI font (forms, lists, buttons)
- **Museo Moderno**: Display font (logo, headings)

---

## 📁 Project Structure

```
mobile/
├── lib/
│   ├── core/
│   │   ├── theme/              # Design system (colors, typography, spacing)
│   │   ├── services/           # Business logic services
│   │   ├── utils/              # Utilities
│   │   └── constants/          # App constants
│   ├── features/
│   │   ├── global/             # Splash, onboarding, language, role selection
│   │   ├── auth/               # Authentication flows
│   │   ├── passenger/          # Passenger features
│   │   └── driver/             # Driver features
│   ├── shared/
│   │   ├── widgets/            # Reusable UI components
│   │   └── models/             # Data models
│   ├── navigation/             # Go Router configuration
│   └── main.dart               # App entry point
├── assets/
│   ├── images/                 # Logo, icons
│   └── fonts/                  # Helvetica, Museo Moderno
└── pubspec.yaml                # Dependencies
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.x or higher
- Android Studio / Xcode (for mobile development)
- VS Code with Flutter extension (recommended)
- Supabase account

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd MRMSLIMO.APP/mobile
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Supabase**
   - Create `lib/core/config/supabase_config.dart`
   - Add your Supabase URL and anon key

4. **Run the app**
   ```bash
   flutter run
   ```

See [flutter_setup_guide.md](../flutter_setup_guide.md) for detailed setup instructions.

---

## 📊 Database Schema

Complete Supabase schema includes:
- **Users & Profiles**: Passengers, drivers with role-based access
- **Loyalty Tokens**: Balance, transactions, redemption
- **Rides**: Booking, tracking, pricing, ratings
- **Messages**: Chat, voice, interpreter with translation
- **Support**: Tickets, SOS, security events
- **Driver Features**: Academy, documents, membership, verification

See [supabase_schema.sql](../supabase_schema.sql) for full schema.

---

## 🧪 Testing

```bash
# Unit tests
flutter test

# Integration tests
flutter test integration_test/

# E2E tests (Patrol)
patrol test
```

---

## 📱 Build & Deploy

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

---

## 🗺 Roadmap

### Phase 1: Planning & Architecture ✅
- [x] Design system specification
- [x] Supabase schema design
- [x] Flutter code examples
- [x] Stitch screen mapping

### Phase 2: Core Infrastructure (In Progress)
- [ ] Flutter project setup
- [ ] Design system implementation
- [ ] Core widgets (AppBar, Buttons, Inputs)
- [ ] Supabase integration
- [ ] Navigation setup

### Phase 3: Global & Auth Flows
- [ ] Splash & onboarding
- [ ] Language/role selection
- [ ] Passenger/driver authentication

### Phase 4: Passenger App
- [ ] Home & booking flow
- [ ] Ride lifecycle
- [ ] Messages & interpreter
- [ ] Tokens & rewards
- [ ] Profile & settings

### Phase 5: Driver App
- [ ] Home & online toggle
- [ ] Ride management
- [ ] Earnings dashboard
- [ ] Academy & membership
- [ ] Selfie verification

### Phase 6: Translation Features
- [ ] Chat translation
- [ ] Voice message translation
- [ ] Interpreter Mode
- [ ] Quick phrases

### Phase 7: Testing & Polish
- [ ] Unit & integration tests
- [ ] E2E tests
- [ ] Animations & transitions
- [ ] Performance optimization
- [ ] Accessibility

---

## 📄 License

Proprietary - Mr&Ms Limo

---

## 🤝 Contributing

This is a private project. For questions or support, contact the development team.

---

**Built with ❤️ for Mr&Ms Limo**
