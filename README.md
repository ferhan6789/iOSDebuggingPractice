# iOS Debugging Practice (Swift / SwiftUI / Concurrency)

A set of **buggy mini-challenges** you can run in Xcode (Swift Package) or via `swift test`. 
Fix the bugs so the tests pass. Great for interview prep — and ready to post on GitHub.

## How to Use
1. Open **Xcode** → `File > Open...` → select the folder `iOSDebuggingPractice` (Package.swift).
2. Or run tests in terminal: `swift test` (macOS 13+, Swift 5.9).
3. Each module has **intentional bugs** marked with `// BUG:` or `// TODO:`. 
   Your goal: fix code so all tests pass.

## Modules
- **BuggyCore**: Pure Swift logic bugs (ranges, indices, optionals).
- **BuggyNetworking**: Async/await, decoding, main-thread updates.
- **BuggyMemory**: Retain cycles, escaping closures, weak/unowned.
- **BuggySwiftUI**: State management glitches and view updates.

## Tips
- Use **breakpoints** + **LLDB** (`po`, `p`, `bt`).
- Profile with **Instruments** (Time Profiler, Leaks).
- Read failing test messages — they hint at the fix.

---
© Your Name. MIT License.
