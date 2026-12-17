# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project overview

ZenCoreGraphics is a small library of Core Graphics extensions and operators:
`CGPoint`, `CGSize`, `CGRect`, `CGVector`, `CGPath`, `CGAffineTransform`.

- Distribution: **Swift Package Manager only** (CocoaPods support was dropped — do not add a podspec).
- Swift tools version: **6.4**, language mode: **Swift 6** (strict concurrency checking is on).
- Platforms: iOS 26+, tvOS 26+, macOS 26+, watchOS 26+.
- Product: a single **static** library `ZenCoreGraphics`.
- Dependency: [ZenSwift](https://github.com/roland19deschain/ZenSwift). It is also used by
  [ZenUIKit](https://github.com/roland19deschain/ZenUIKit), so keep their major versions of ZenSwift compatible.

## Layout

```
Package.swift
Sources/
  AffineTransform/   CGAffineTransform extensions
  Path/              CGPath extensions
  Point/             CGPoint extensions, operators and [CGPoint] helpers
  Rect/              CGRect extensions
  Size/              CGSize extensions and operators
  Vector/            CGVector extensions and operators
Tests/ZenCoreGraphicsTests.swift   XCTest target (currently empty)
```

## Build & test

```bash
swift build
swift test
# every platform must compile, not only macOS:
xcodebuild -scheme ZenCoreGraphics -destination 'generic/platform=iOS' build
xcodebuild -scheme ZenCoreGraphics -destination 'generic/platform=tvOS' build
xcodebuild -scheme ZenCoreGraphics -destination 'generic/platform=watchOS' build
```

After code changes, build and run the tests to verify them; the build must stay free of warnings.

## Conventions

### Files and naming
- One feature per file, named `<ExtendedType>+<Feature>.swift`, placed in `Sources/<Type>/` (e.g. `Sources/Point/CGPoint+Computation.swift`).
- Global operators for a type live in `<Type>+MathOperations.swift`.
- Files import only `CoreGraphics` (and `ZenSwift` when needed) — no UIKit/AppKit, the code must compile on every platform.

### Code style
- Indent with **tabs**.
- Public extensions are declared as `public extension Type { ... }` with a blank line
  after the opening brace and before the closing brace.
- Long calls are split one argument per line (see existing files).
- Group declarations with `// MARK: - <Section>` comments (`Stored Properties`, `Life Cycle`, protocol names).
- Prefer implicit returns for single-expression bodies.

### Public API
- The library is consumed by other projects: **do not rename, remove or change signatures/behaviour
  of public declarations** unless explicitly requested. Additive changes are fine.
- Everything meant for consumers must be `public`.
- Keep the code compatible with Swift 6 strict concurrency: no mutable global/static stored state,
  no `@unchecked Sendable` without a justification.
- Public value types are marked `Sendable` when it is logically safe
  (conditionally — `where T: Sendable` — for generic wrappers).

### Documentation
Every public declaration has a `///` doc comment (no `/** */` blocks) in the following order:

````swift
/// One-sentence summary of what the declaration returns or does.
///
/// Optional discussion: edge cases, `nil` results, complexity, preconditions.
///
/// ```swift
/// CGPoint(x: 0, y: 0).distance(to: CGPoint(x: 3, y: 4)) // 5
/// ```
///
/// - Parameter point: Description of the single parameter.
/// - Returns: Description of the result.
func distance(to point: CGPoint) -> CGFloat
````

- Use `- Parameters:` with an indented list (`///   - name: ...`) when there is more than one parameter.
- Use `- Throws:` for throwing APIs, `- Precondition:` / `- Warning:` for crash conditions.
- Code examples use fenced ```` ```swift ```` blocks; the results in examples must be correct.
- Refer to code with backticks (`nil`, `true`, `Int`), write "a Boolean value" for `Bool` results.
- Members that implement standard protocol requirements (`==`, `hash(into:)`, `description`,
  `init(from:)`, `encode(to:)`, literal initializers) inherit their documentation and need no comment.

## Repository rules
- Do not commit, push, tag or create branches unless the maintainer explicitly asks; leave changes in the working tree for review.
- `LICENSE` intentionally has no year in the copyright line.
