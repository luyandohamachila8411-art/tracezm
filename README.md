# 🌿 Produce Traceability App

A mobile application built with **React Native + Expo** for tracking produce batches in informal markets (Lusaka, Zambia). Farmers log produce handling steps, consumers verify safety by scanning QR codes, and admins monitor compliance via a web dashboard.

---

## 📦 Tech Stack

| Layer | Technology |
|---|---|
| Mobile App | React Native + Expo (SDK 54) |
| Navigation | React Navigation (Native Stack) |
| Database | expo-sqlite (local, offline-first) |
| State | React Context / Providers |
| QR Codes | `qrcode` (generation) + `expo-camera` (scanning) |
| Admin Web | Vite + React + TypeScript |
| Backend (optional) | Supabase |

---

## 🚀 Getting Started

### Prerequisites

- [Node.js](https://nodejs.org/) (v18 or higher)
- [Expo Go](https://expo.dev/go) app installed on your phone **or** an Android emulator

### 1. Install Dependencies

```bash
npm install
```

### 2. Start the App

```bash
npm start
```

This opens the Expo Dev Tools in your browser. Then:
- **Phone**: Scan the QR code with the Expo Go app
- **Android Emulator**: Press `a` in the terminal
- **Web**: Press `w` in the terminal

### 3. (Optional) Start the Admin Web Dashboard

```bash
cd admin-web
npm install
npm run dev
```

The admin web app runs at `http://localhost:5173` by default.

---

## 🔑 Default Credentials

| Role | Username | PIN |
|---|---|---|
| Admin | `admin` | `1234` |
| Farmer | Register a new account | — |

---

## 📱 How the App Works

### Role Selection
When you open the app, you choose your role:
- **🌾 Farmer** — Create and manage produce batches
- **📷 Consumer** — Scan QR codes to check batch safety
- **👤 Admin** — Monitor compliance and view all data

---

### 🌾 Farmer Flow

1. **Login / Register** — PIN-based authentication stored locally
2. **Dashboard** — Overview of your batches and quick actions
3. **Create a Batch** — Enter produce name, harvest date, and farm location
4. **Log Handling Steps** — Record each step: Washing, Packaging, Storage, or Transport
   - For **Washing**: choose water source (tap / borehole / river) — this affects the safety score
5. **View QR Code** — A QR code is auto-generated for each batch; display or print it for consumers
6. **Profile** — View and edit your farmer profile

---

### 📷 Consumer Flow

1. **QR Scanner** — Opens the camera directly
2. **Scan a QR code** on a produce batch
3. **View Batch Info** — See:
   - Produce name, farm origin, harvest date
   - Full handling history
   - **Safety Status** (traffic-light indicator):
     - 🟢 **Green** — Safe practices (tap water, refrigerated storage, covered transport)
     - 🟡 **Yellow** — Caution (mixed practices)
     - 🔴 **Red** — High risk (river water, poor handling)

No login required for consumers.

---

### 👤 Admin Flow

Login with the admin PIN, then access:

| Screen | What it shows |
|---|---|
| **Dashboard** | Summary stats, recent activity |
| **All Batches** | Every batch from every farmer, filterable by safety status |
| **Handling Logs** | All logged handling steps across all batches |
| **Compliance Report** | Aggregated stats: total batches, safety breakdown percentages |
| **Farm Map** | Map view of farm locations |

---

## 🗂️ Project Structure

```
/                          ← React Native / Expo root
├── App.tsx                ← App entry point & navigation setup
├── app.json               ← Expo config
├── src/
│   ├── screens/
│   │   ├── RoleSelectionScreen.tsx
│   │   ├── farmer/
│   │   │   ├── FarmerLoginScreen.tsx
│   │   │   ├── FarmerRegisterScreen.tsx
│   │   │   ├── FarmerDashboardScreen.tsx
│   │   │   ├── CreateBatchScreen.tsx
│   │   │   ├── BatchListScreen.tsx
│   │   │   ├── BatchDetailScreen.tsx
│   │   │   ├── LogHandlingScreen.tsx
│   │   │   └── FarmerProfileScreen.tsx
│   │   ├── consumer/
│   │   │   ├── QRScannerScreen.tsx
│   │   │   └── BatchInfoScreen.tsx
│   │   └── admin/
│   │       ├── AdminLoginScreen.tsx
│   │       ├── AdminDashboardScreen.tsx
│   │       ├── AllBatchesScreen.tsx
│   │       ├── HandlingLogsScreen.tsx
│   │       ├── ComplianceReportScreen.tsx
│   │       └── FarmMapScreen.tsx
│   ├── providers/         ← React Context providers (auth, batch state)
│   ├── database/          ← expo-sqlite setup and queries
│   ├── models/            ← TypeScript types/interfaces
│   ├── services/          ← QR and safety-scoring logic
│   ├── components/        ← Shared UI components
│   └── styles/            ← Shared style constants
└── admin-web/             ← Vite + React admin web dashboard
```

---

## 🧮 Safety Scoring Logic

The safety score is auto-calculated from the handling logs of each batch:

| Step | Condition | Risk Points |
|---|---|---|
| Washing | Tap water | 0 (safe) |
| Washing | Borehole | +1 (caution) |
| Washing | River water | +3 (high risk) |
| Storage | Refrigerated | 0 (safe) |
| Storage | Basic | +1 (caution) |
| Transport | Covered | 0 (safe) |
| Transport | Basic | +1 (caution) |

**Final status:**
- 🟢 **Green**: Total score = 0
- 🟡 **Yellow**: Total score 1–2
- 🔴 **Red**: Total score ≥ 3

---

## 📴 Offline-First Design

All core functionality works **without an internet connection**:
- Batches, handling logs, and QR codes are stored in a local SQLite database
- QR codes are generated and scanned fully on-device
- The optional Supabase integration can be used for cloud sync

---

## 🛠️ Common Issues

**App won't start?**
```bash
npm start -- --clear
```

**Camera / QR scanner not working?**
- Make sure you granted camera permissions when prompted
- Only works on a physical device or emulator with camera support (not in web mode)

**Database errors / corrupted state?**
- Uninstall and reinstall the Expo Go app to reset the local database

---

## 📄 License

Academic / prototype system for demonstration purposes.
