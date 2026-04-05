# Journal (iOS)

Native SwiftUI app matching `docs/PRD.md`: one **`M/D/YYYY`** line per calendar day, **newer days at the top**, **no clock times**, **local** JSON auto-save (debounced + on background), **today** continues at the **bottom** of today’s body with the keyboard focused at the **end** after launch.

## Run in the Simulator (no iPhone required)

1. Install **Xcode** from the Mac App Store (the **Simulator** ships with Xcode; Command Line Tools alone are not enough).
2. Open the project: double-click **`Journal/Journal.xcodeproj`** or run `open Journal/Journal.xcodeproj` from the repo root.
3. In the Xcode toolbar, choose an **iPhone** simulator (e.g. **iPhone 16**).
4. Press **⌘R** (Run). The app builds and launches in the Simulator.

**Signing:** If Xcode reports a signing error, select the **Journal** target → **Signing & Capabilities** → enable **Automatically manage signing** and pick your **Team** (a free Apple ID works for Simulator).

## Project layout

| Path | Role |
|------|------|
| `Journal/JournalApp.swift` | App entry |
| `Journal/ContentView.swift` | Scrollable day sections |
| `Journal/JournalStore.swift` | Load/save + `ensureToday()` |
| `Journal/EndCaretTextEditor.swift` | `UITextView` wrapper, caret at end for today |
| `Journal/DayEntry.swift` | `Codable` model (`yyyy-MM-dd` id + body) |

Data file: **Application Support** / `journal.json`.

## Optional: build from Terminal

With Xcode installed and selected:

```bash
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
cd Journal
xcodebuild -scheme Journal -destination 'platform=iOS Simulator,name=iPhone 16' build
```

Use **Open Developer Tool → Simulator** from Xcode if you want the Simulator without running from Xcode once a build is installed (still requires Xcode on the machine).
