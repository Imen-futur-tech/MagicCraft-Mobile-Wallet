# MagicCraft Mobile Wallet

## Overview
MagicCraft Wallet is a minimal, non-custodial EVM wallet supporting Ethereum, Binance Smart Chain, and Polygon, with MCRT token support.

## Features
- Wallet creation/import (BIP39/BIP44)
- Secure storage with passcode & biometrics
- Dashboard with balances & recent transactions
- Send/Receive with QR code scanner
- Multi-network management + Custom RPC support
- MagicCraft dark fantasy theme
- Auto-lock on background
- Error handling for offline/RPC issues

## Setup

### Requirements
- Flutter SDK: 3.x
- Android Studio / Xcode
- Dart: 2.18+

### Installation
```bash
flutter pub get
```
Set up environment variables in `env.json` for RPC endpoints and token contract addresses.

### Build Android APK
```bash
flutter build apk --release
```

### Build iOS
```bash
flutter build ios --release
```

## Architecture
- **UI**: Flutter Widgets
- **Wallet**: web3dart
- **Secure Storage**: flutter_secure_storage
- **Biometrics**: local_auth
- **QR**: qr_code_scanner
- **Persistence**: shared_preferences

## Adding Custom RPC
Navigate to `Manage Networks` in settings, enter Name, RPC URL, Chain ID, and Symbol.


## License
MIT
