# URBONT - Urban Transportation Platform

**Breaking Language Barriers in Ride-Sharing**

URBONT is a comprehensive ride-sharing platform built with Flutter that connects English-speaking passengers with Spanish-speaking drivers through real-time translation and voice interpretation.

---

## 🚀 Features

### Passenger App
- ✅ **Multi-step Booking Flow** - 4-step booking with token redemption
- ✅ **Real-time Translation** - Chat with dual-language message bubbles
- ✅ **Interpreter Mode** - Voice-to-voice translation (EN ↔ ES)
- ✅ **Loyalty Tokens** - Earn and redeem tokens for rides
- ✅ **Favorite Drivers** - Save and request preferred drivers
- ✅ **Trusted Contacts** - Share ride details with emergency contacts
- ✅ **Support System** - Help center, tickets, and live chat

### Driver App
- ✅ **Professional Dashboard** - Online toggle, stats, earnings
- ✅ **Ride Management** - Accept, en route, in progress, complete
- ✅ **Earnings Dashboard** - Weekly charts, payout history
- ✅ **Academy** - Gamified training with XP and levels
- ✅ **3-Step Onboarding** - Basic info, vehicle details, verification

### Admin Panel
- ✅ **Dashboard** - Revenue charts, active drivers/passengers
- ✅ **Driver Management** - Approve, suspend, view profiles
- ✅ **Passenger Management** - View history, ban/unban
- ✅ **Financials** - Approve payouts, track fees
- ✅ **Settings** - Pricing rules, token economy, membership plans

### Translation & Language Features (USP)
- ✅ **Google Cloud Translation API** - Real-time EN ↔ ES translation
- ✅ **Speech-to-Text** - Voice message transcription
- ✅ **Text-to-Speech** - Voice message playback
- ✅ **Auto Language Detection** - Automatic source language detection
- ✅ **Translation Cache** - Optimized API usage

---

## 🛠️ Tech Stack

- **Frontend**: Flutter 3.x (Dart)
- **Backend**: Supabase (PostgreSQL, Realtime, Auth)
- **Maps**: Google Maps API
- **Translation**: Google Cloud Translation API
- **Speech**: Google Cloud Speech-to-Text & Text-to-Speech
- **State Management**: Riverpod
- **Navigation**: Go Router
- **Charts**: fl_chart

---

## 📂 Project Structure

```
lib/
├── admin/                          # Admin Panel (Flutter Web)
│   ├── dashboard_screen.dart
│   ├── drivers_screen.dart
│   ├── passengers_screen.dart
│   ├── financials_screen.dart
│   └── settings_screen.dart
├── core/
│   ├── services/                   # Core Services
│   │   ├── translation_service.dart
│   │   ├── speech_to_text_service.dart
│   │   ├── text_to_speech_service.dart
│   │   ├── google_maps_service.dart
│   │   └── supabase_service.dart
│   └── theme/                      # Design System
│       ├── urbont_colors.dart
│       ├── urbont_typography.dart
│       └── urbont_spacing.dart
├── features/
│   ├── auth/                       # Authentication
│   ├── chat/                       # Chat & Interpreter Mode
│   ├── driver/                     # Driver App
│   │   ├── home/
│   │   ├── onboarding/
│   │   ├── rides/
│   │   ├── earnings/
│   │   ├── academy/
│   │   └── profile/
│   ├── global/                     # Splash, Onboarding, Language
│   └── passenger/                  # Passenger App
│       ├── booking/
│       ├── home/
│       ├── messages/
│       ├── profile/
│       ├── support/
│       ├── tokens/
│       └── trips/
├── navigation/
│   └── app_router.dart             # Go Router Configuration
└── shared/
    └── widgets/                    # Reusable UI Components
```

---

## 🔧 Setup Instructions

### Prerequisites
- Flutter SDK 3.x or higher
- Dart SDK 3.x or higher
- Google Cloud account (for APIs)
- Supabase account

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/urbont-app.git
   cd urbont-app/mobile
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API Keys**
   
   Create a `.env` file in the `mobile/` directory:
   ```env
   GOOGLE_MAPS_API_KEY=your_maps_api_key
   GOOGLE_TRANSLATION_API_KEY=your_translation_api_key
   GOOGLE_SPEECH_API_KEY=your_speech_api_key
   GOOGLE_TTS_API_KEY=your_tts_api_key
   ```

4. **Configure Supabase**
   
   Update `lib/core/services/supabase_service.dart` with your Supabase credentials.

5. **Run the app**
   ```bash
   # Mobile (iOS/Android)
   flutter run
   
   # Web (Admin Panel)
   flutter run -d chrome
   ```

---

## 🌐 Google Cloud APIs

Enable the following APIs in Google Cloud Console:
- Maps JavaScript API
- Places API
- Distance Matrix API
- Cloud Translation API
- Cloud Speech-to-Text API
- Cloud Text-to-Speech API

---

## 📊 Database Schema

The app uses Supabase with the following main tables:
- `users` - User accounts (passengers, drivers, admins)
- `drivers_profile` - Driver-specific data
- `passengers_profile` - Passenger-specific data
- `rides` - Ride records
- `tokens` - Loyalty token transactions
- `favorites` - Favorite driver relationships
- `support_tickets` - Customer support tickets
- `payout_requests` - Driver payout requests

See `supabase_schema.sql` for complete schema.

---

## 🎨 Design System

URBONT uses a consistent design system:
- **Primary Color**: Navy (#0A2140)
- **Accent Color**: Blue (#1F6FEB)
- **Typography**: Helvetica + Museo Moderno
- **Spacing**: 4px base unit (xs, sm, md, lg, xl)

---

## 📱 Screens Implemented

### Phase 2-3: Core Infrastructure & Auth (✅ Complete)
- Splash & Onboarding
- Language Selection (EN/ES)
- Role Selection (Passenger/Driver)
- Passenger Auth (Sign In, Create Account, Forgot Password)
- Driver Auth (Sign In, Registration, Pending Review)

### Phase 4: Passenger App (✅ Complete)
- Home Screen
- Booking Flow (4 steps)
- Ride Lifecycle (Before, During, After)
- Trips List & Detail
- Messages & Chat
- Support Screens
- Profile & Settings
- Loyalty Tokens
- Favorite Drivers
- Referral System
- Trusted Contacts
- Payment Methods

### Phase 5: Driver App (✅ Complete)
- Home Dashboard
- Ride Management (En Route, In Progress, Complete)
- Earnings Dashboard
- Academy (Gamification)
- Profile & Documents
- 3-Step Onboarding

### Phase 6: Translation Features (✅ Complete)
- Translation Service
- Chat with Dual-Language Bubbles
- Interpreter Mode (Split-Screen)
- Google Cloud API Integration

### Phase 7: Admin Panel (✅ Complete)
- Dashboard Overview
- Driver Management
- Passenger Management
- Financials & Payouts
- System Settings

---

## 🚧 Pending Features

- Receipt PDF generation
- Voice recording implementation
- Supabase real-time integration
- Push notifications
- Payment gateway integration
- Unit & integration tests

---

## 📄 License

This project is proprietary and confidential.

---

## 👥 Team

**URBONT Development Team**

---

## 📞 Support

For questions or issues, contact: support@urbont.com

---

**Built with ❤️ using Flutter**
