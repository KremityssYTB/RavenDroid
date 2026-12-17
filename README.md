# RAVEN GPT — iOS

A standalone SwiftUI companion dashboard for CODM practice settings. It does not inject into CODM, modify game memory/assets, automate aiming, or bypass anti-cheat.

## Features
- Monochrome RAVEN GPT interface
- Practice profile controls for sensitivity notes and built-in aim-assist reminders
- Ultra-realistic graphics checklist (apply supported options inside CODM)
- Device and iOS version detection
- No jailbreak required to run the companion app when properly signed

## Build
Open `RavenGPT.xcodeproj` in Xcode on macOS, select an iOS device/simulator, then build. GitHub Actions validates the project with a macOS runner and can produce an unsigned simulator build artifact.

A signed IPA requires your Apple signing credentials and provisioning profile; this repository does not contain certificates.

## Safety
The app is a settings companion only. It does not alter CODM or evade game security.
