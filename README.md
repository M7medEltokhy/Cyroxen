<div align="center">
  <img src="assets/images/logo_without_bg.png" alt="Cyroxen Logo" width="110" />
  <h1>CYROXEN</h1>
  <p><strong>AI-Powered Security Operations Center (SOC) — Mobile Console</strong></p>
  <p>From host telemetry to automated threat analysis and analyst response, on the go.</p>

  <p>
    <img src="https://img.shields.io/badge/Flutter-Mobile%20App-02569B?logo=flutter&logoColor=white" alt="Flutter" />
    <img src="https://img.shields.io/badge/Dart-%5E3.11.0-0175C2?logo=dart&logoColor=white" alt="Dart ^3.11.0" />
    <img src="https://img.shields.io/badge/State-BLoC%20%2F%20Cubit-blueviolet" alt="BLoC / Cubit" />
    <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-0F203A" alt="Clean Architecture" />
  </p>
</div>

---

## Overview

**Cyroxen** is the cross-platform Flutter mobile client for the **Cyroxen SOC Ecosystem** — an AI-powered security operations platform built as a graduation project to bring real-time telemetry, threat mitigation, resource monitoring, investigation reports, and session auditing directly to SOC Analysts and Super Admins.

### How Cyroxen Fits in the SOC Ecosystem

The full Cyroxen platform connects endpoint telemetry to automated AI investigation and analyst consoles:

```text
Collectors (Windows / Linux Tracee / Syslogs)
        │
        ▼  Normalized Schema
.NET Backend (REST API + SignalR) ──► MySQL (Events & AI Results)
        │
        ├──► LangGraph SOC AI Engine
        │      ├─ ONNX Detection (BETH)
        │      ├─ Sigma Rules (211 live rules: 14 curated + 197 SigmaHQ)
        │      └─ Local LLM Investigation (Ollama qwen2.5:7b)
        │
        └──► Analyst Consoles
               ├─ Web Console (React · cyroxen.app)
               └─ Mobile App (Flutter · this repository)
```

---

## Screenshots

Screenshots are stored in [`docs/screenshots/`](docs/screenshots/). The previews below are taken from the Cyroxen mobile showcase (`SOC_Presentation_v3.pptx`):

<table>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/01-sign-in.png" alt="Sign-in Screen" width="210" /><br />
      <sub><strong>Sign-in</strong> — Username/password &amp; Google entry</sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/02-overview.png" alt="Security Overview" width="210" /><br />
      <sub><strong>Security Overview</strong> — Daily alerts, actions &amp; 2h UTC chart</sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/03-mitigated-threats.png" alt="Mitigated Threats" width="210" /><br />
      <sub><strong>Mitigated Threats</strong> — Resolved detections &amp; quarantine</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/04-event-details.png" alt="Event Details" width="210" /><br />
      <sub><strong>Event Details</strong> — AI analysis, response &amp; linked report</sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/05-reports.png" alt="Reports" width="210" /><br />
      <sub><strong>Reports</strong> — Email delivery &amp; review status</sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/06-sessions.png" alt="User Sessions" width="210" /><br />
      <sub><strong>User Sessions</strong> — Super Admin session auditing</sub>
    </td>
  </tr>
</table>

> **Adding more screenshots:** Drop additional captures (for example `07-resources.png`, `08-forgot-password.png`, or light-theme captures) inside [`docs/screenshots/`](docs/screenshots/) and reference them in the table above.

---

## Key Features

### Authentication & Session Security
- **Branded Launch & Session Restore**: Native launch handoff (`flutter_native_splash`) into an animated splash screen while `SessionCubit` restores tokens.
- **Sign-In & Recovery Flows**: Username/password login, password reset (`ForgotPasswordScreen` & `CheckEmailScreen`), and an extensible `GoogleIdTokenProvider` hook.
- **MFA Domain Support**: Use cases, DTOs, and cubit state for TOTP MFA verification and setup (`VerifyMfaUseCase`, `GetMfaSetupInfoUseCase`, `CompleteMfaSetupUseCase`).
- **Secure Token Lifecycle**: Encrypted persistence via `flutter_secure_storage` with automatic bearer injection (`AuthInterceptor`) and token refresh rotation (`RefreshTokenInterceptor`).

### SOC Operations Console
- **Events (Security Overview)**: Summary cards for daily alerts and actions, an interactive 2-hour UTC bar chart (`AlertsActionsChart`), and an event timeline linking to `EventDetailsScreen`.
- **Resources (Resource Monitoring)**: Host utilization strip and gauges covering CPU, Memory, Storage, and Network health.
- **Mitigated (Threats & Response)**: Threat history with severity/host metadata and one-tap **Quarantine / Release host** control (`POST /api/mobile/threats/{logId}/quarantine`).
- **Reports**: Security report feed with `Checked` / `Not Checked` review tracking and `ReportDetailsScreen`.
- **Sessions (Role-Gated)**: Dedicated **User sessions** tab visible exclusively to `Super Admin` accounts for auditing active and signed-out analyst sessions.
- **Resilient UX**: Real-first `MobileFeedRepositoryImpl` with automatic `HomeMockData` fallback when offline or unhosted, `Skeletonizer` shimmer loading, pull-to-refresh, empty states, and **Dark / Light** theme switching (`ThemeCubit`).

---

## Tech Stack

| Category | Packages / Tools |
| :--- | :--- |
| **Framework** | Flutter (Dart `^3.11.0`) |
| **State Management** | `flutter_bloc` (`Cubit`), `equatable`, `freezed` |
| **Dependency Injection** | `get_it`, `injectable` |
| **Networking** | `dio`, `retrofit`, `json_serializable` |
| **Navigation** | `auto_route` (`AppRouter`) |
| **Storage** | `flutter_secure_storage`, `shared_preferences` |
| **UI & Styling** | `flutter_screenutil`, `skeletonizer`, `gap`, `flutter_native_splash`, Inter variable font |
| **Testing** | `flutter_test` |

---

## Project Structure

```text
lib/
├── main.dart                          # App bootstrap & native splash preserve
├── injector.dart                      # GetIt + Injectable initialization
├── injector.config.dart               # Generated DI graph
├── src/
│   ├── app.dart                       # CyroxenApp root, ThemeCubit & session routing
│   ├── config/
│   │   └── app_config.dart            # Build-time BASE_URL via --dart-define-from-file
│   └── core/
│       ├── api/                       # Dio/Retrofit helpers, error parser, endpoints, interceptors
│       ├── controller/                # ThemeCubit
│       ├── di/                        # AppModule & NetworkModule
│       ├── navigation/                # AutoRoute configuration (app_router.dart)
│       ├── preferences/               # SharedPreferences wrapper
│       ├── session/                   # SecureTokenStorage & AuthTokens
│       ├── state/                     # BaseState<T> sealed state
│       ├── theme/                     # AppColors, AppTextStyle, AppThemes (dark & light)
│       ├── usecase/                   # Base UseCase abstractions
│       └── widgets/                   # Shared AuthShell, buttons, fields, snackbars, UI kit
└── feature/
    ├── auth/
    │   ├── data/                      # AuthApiService, MobileLoginService, DTOs, mappers, repo impl
    │   ├── domain/                    # Entities, AuthRepository, GoogleIdTokenProvider, use cases
    │   └── presentation/              # Splash, Login, ForgotPassword, CheckEmail & cubits
    └── home/
        ├── data/                      # MobileApiService, DTOs, HomeMockData, MobileFeedRepositoryImpl
        └── presentation/              # HomeScreen shell, 5 tabs, details screens, charts & cards

test/
├── widget_test.dart
└── home_skeletonizer_and_endpoints_test.dart
```

---

## API Integration

Base URL defaults to `http://10.0.2.2:5086` (Android emulator host loopback) and can be configured at build time via `config/dart_defines.dev.json`.

| Domain | Endpoints |
| :--- | :--- |
| **Auth** (`AuthEndpoints`) | `POST /api/auth/login`, `POST /api/auth/google`, `POST /api/auth/refresh`, `POST /api/auth/logout`, `GET /api/auth/me`, `POST /api/auth/forgot-password`, `POST /api/auth/mfa/verify`, `GET /api/auth/mfa/setup-info`, `POST /api/auth/mfa/complete` |
| **Mobile SOC** (`MobileEndpoints`) | `POST /api/mobile/auth/login`, `GET /api/mobile/dashboard`, `GET /api/mobile/threats`, `GET /api/mobile/reports`, `GET /api/mobile/resources`, `POST /api/mobile/threats/{logId}/quarantine` |

---

## Getting Started

### Prerequisites
- Flutter SDK compatible with Dart `^3.11.0`
- Android Studio / Xcode (for running on emulators or physical devices)

### Setup & Run

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Run code generation** *(only needed after modifying `@freezed`, `@JsonSerializable`, `@RestApi`, `@Injectable`, or `@AutoRouterConfig` files)*
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

3. **Run the app**
   ```bash
   flutter run --dart-define-from-file=config/dart_defines.dev.json
   ```
   > You can edit `config/dart_defines.dev.json` (`BASE_URL`) to point to your hosted backend or local network IP.

4. **Regenerate native splash assets** *(if `flutter_native_splash.yaml` changes)*
   ```bash
   dart run flutter_native_splash:create
   ```

### Running Checks & Tests

```bash
flutter analyze
flutter test
```

---

## Ecosystem Benchmarks 

- **Security Hardening**: PBKDF2 SHA-256 (100k iterations, salted), TOTP MFA enforced for Super Admin, 15-minute access tokens with refresh rotation, and full audit trails.
- **Detection Models**:
  - **BETH** (Production ONNX model): `94.32%` accuracy, `0.9476` F1, `0.99` recall on suspicious events (`5.7 ms` benign early-exit).
  - **CIC-IDS-2017** (MLP): `97.59%` accuracy, `92.11%` F1.
  - **UNSW-NB15** (Random Forest): `97.68%` accuracy.
- **Cloud Deployment**: Live on AWS (`SOC-Server` on T4 GPU + `SOC-Victim` host), `qwen2.5:7b` via Ollama (`40 tok/s`, `240 analyses/min` at 12x concurrency), `211` Sigma rules, exposed via Cloudflare Tunnel.
