# 🍔 Food Fight — Flutter Game

A fun, fast-paced Flutter game where you battle an AI opponent to claim the
tastiest food items on a grid. Choose any grid size from **3×3 to 12×12**,
take turns picking cells with your rival AI, and see who racks up the
highest food score!

## ✨ Features

- 🏠 **Home Screen** — animated title, grid-size slider (3×3 → 12×12), Play button
- 🥊 **Food Fight Game** — turn-based grid game against an AI
- 🤖 **AI Opponent** — greedy strategy (mostly picks the highest-value food
  left, occasionally picks randomly to feel more natural)
- 📊 **Live Scoreboard** — see your score vs the AI's score update in real time
- 🏆 **Game Over Screen** — win / lose / tie summary with final scores
- 🔄 **Restart** — instantly replay the same grid size
- 🏠 **Back to Home** — return to the main menu to pick a new grid size
- 🎨 **Attractive UI** — warm gradient theme, rounded cards, smooth animations

## 📂 Project Structure

```
food_fight_game/
├── lib/
│   ├── main.dart                     # App entry point
│   ├── models/
│   │   └── food_cell_model.dart      # Food cell + food pool data
│   ├── screens/
│   │   ├── home_screen.dart          # Home / menu screen
│   │   ├── game_screen.dart          # Main game logic + grid
│   │   └── game_over_screen.dart     # Result screen
│   └── widgets/
│       └── food_cell_widget.dart     # Single grid cell UI
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── README.md
```

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.0.0 or newer)
- Android Studio / VS Code with the Flutter & Dart plugins
- An emulator, simulator, or physical device

### Run locally

```bash
git clone https://github.com/<your-username>/food_fight_game.git
cd food_fight_game
flutter pub get
flutter run
```

## 🕹️ How to Play

1. On the Home Screen, drag the slider to choose a grid size (3×3 up to 12×12).
2. Tap **PLAY** to start the match.
3. Tap any hidden cell (❓) on your turn to reveal a food item and add its
   points to your score.
4. The AI automatically takes its turn right after you.
5. Once every cell is picked, the **Game Over** screen shows the winner.
6. Tap **RESTART** to play the same grid size again, or **BACK TO HOME** to
   choose a different size.

## ☁️ Uploading to GitHub

1. Create a new empty repository on GitHub (do **not** initialize it with a
   README, so it stays empty).
2. Unzip this project locally, then from inside the `food_fight_game` folder run:

```bash
git init
git add .
git commit -m "Initial commit: Food Fight Flutter game"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main
```

3. Refresh your GitHub repo page — the full project will now be there.

## 🛠️ Tech Stack

- **Flutter** (Material 3)
- Pure Dart — no external state-management packages required

## 📄 License

Free to use, modify, and share for learning or personal projects.
