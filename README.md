# Syntax42

**Syntax42** is a polyglot programming language discovery game and open-source showcase built around every `programming` entry in the official [GitHub Linguist](https://github.com/github-linguist/linguist) registry.

Each language lives in its own dedicated source directory under `deck/`, using native extensions and authentic syntax—centered around the number `42` and core algorithmic challenges (`6 * 7 = 42`, Fibonacci, primality testing, palindromes, factorials, string reversal, binary-to-decimal conversion, sorting, GCD, number guessing, array min/max, character frequency, temperature conversion, parity checks, and simple calculators) alongside domain-appropriate implementations for specialized, hardware, shader, query, proof, and esoteric languages.

## Purpose

- Celebrate the breadth of programming language design across modern, historical, functional, object-oriented, procedural, scripting, scientific, assembly, hardware description, and esoteric languages.
- Demonstrate legitimate, accurate language classification with GitHub Linguist using native file extensions and `.gitattributes` disambiguation rules without artificial inflation, placeholder stubs, or misleading overrides.
- Provide an offline-capable interactive web application to recognize languages, predict outputs, spot syntax traps, debug errors, and compare implementations side by side.

## Features

- **Four Game Modes**: Guess the Language, Guess the Output, Identify Correct Syntax, and Find the Programming Error.
- **Difficulty Tiers**: Beginner, Intermediate, and Expert pools.
- **Daily Coding Challenge**: Deterministic date-seeded 5-question mixed challenge with daily streak tracking.
- **Random Language Discovery**: Instantly jump into a random language implementation with metadata and syntax highlighting.
- **Searchable Language Explorer**: Filter all cataloged programming languages by name, file extension, or Linguist parent group.
- **Side-by-Side Comparison**: Compare any two programming languages directly with syntax highlighting and one-click code copy.
- **Progression & Accessibility**: XP, levels, streaks, achievements, local leaderboard, JSON progress backup and restore, configurable and pausable countdown timer, dark/light themes, keyboard shortcuts (`1`–`4`, `Arrow` keys, `Enter`, `/`, `R`, `T`, `P`), responsive mobile navigation, mode statistics, and full offline persistence via `localStorage`.

## Installation & Local Setup

1. Clone or download the repository:
   ```bash
   git clone https://github.com/codest0411/Syntax42.git
   cd Syntax42
   ```
2. **Play Offline Immediately**: Open `index.html` directly in any modern web browser—no server, database, or external API required.
3. **Rebuild & Validate Locally** (optional, requires Python 3.10+ with `pyyaml`, and Node.js 18+):
   ```bash
   python build.py
   python scripts/validate.py
   node scripts/test_web_app.mjs
   ```

## How to Play

1. Open `index.html` (offline) or `game.html` (via a local static server).
2. Select a **Mode**, **Difficulty**, and **Timer** setting, then answer using clicks/taps or keys `1`–`4`.
3. Press `Enter` to advance to the next question, `/` to search the Language Explorer, `R` for Random Discovery, or `T` to switch between Dark and Light modes.
4. Complete Daily Challenges and full rounds to earn XP, unlock achievements, and climb your local leaderboard.

## Project Architecture

```text
Syntax42/
├── deck/                     # Dedicated directories (deck/001..deck/NNN) for each programming language
├── web/
│   ├── styles.css            # Responsive dark/light theme styles and syntax token colors
│   ├── app.js                # Interactive game engine, syntax highlighter, explorer, and persistence
│   └── data.js               # Generated client-side data payload (marked linguist-generated)
├── scripts/
│   ├── languages.yml         # Official GitHub Linguist language registry snapshot
│   ├── validate.py           # Polyglot audit, duplicate/extension checks, and local runtime tests
│   └── test_web_app.mjs      # Node.js verification tests for web app data and markup
├── reports/                  # Generated local verification reports (JSON & Markdown)
├── .github/workflows/        # GitHub Actions CI validation and Linguist verification
├── .gitattributes            # LF normalization, disambiguation overrides, and generated exclusions
├── catalog.json              # Canonical language registry index (name, path, color, extensions)
├── build.py                  # Bundles game.html, web/, catalog.json, and deck/ into offline index.html
├── game.html                 # Web application source template
└── index.html                # Self-contained offline build (marked linguist-generated)
```

## Contribution Guidelines

1. Pick an existing directory in `deck/` (or add a newly added Linguist `programming` language to `catalog.json`, `deck/`, and `.gitattributes`).
2. Keep implementations authentic, readable, and idiomatic to that language's syntax—never copy another language's code or add filler/padding.
3. Validate locally before opening a pull request:
   ```bash
   python build.py
   python scripts/validate.py
   node scripts/test_web_app.mjs
   ```

## License

Linguist metadata attribution is provided in [LINGUIST-LICENSE](LINGUIST-LICENSE) (MIT License, GitHub, Inc.). Original Syntax42 source code and web application assets are open source for educational and polyglot exploration.
