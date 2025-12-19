# Sudoku Master

Sudoku Master is a modern, feature-rich, and battery-friendly Sudoku game built with Flutter. It offers a premium user experience with beautiful themes, smooth animations, and comprehensive statistics.

## Features

### 🎮 Gameplay
- **4 Difficulty Levels**: Easy, Medium, Hard, Expert.
- **Note Mode**: Smart note-taking with auto-clear functionality.
- **Hints**: Intelligent hint system to help you when stuck.
- **Undo/Clear**: Full control over your moves.
- **Timer**: Track your solving speed (can be hidden in settings).
- **Mistake Limit**: Optional challenge mode with a 3-mistake limit.

### 🎨 Visuals & Themes
- **7 Stunning Themes**:
  - **Ocean**: Calming blue tones.
  - **Forest**: Refreshing green palette.
  - **Night**: Dark mode optimization.
  - **Space**: Deep blue with animated stars (OLED friendly).
  - **Retro**: Pixel-art inspired beige and brown.
  - **Paper**: Classic notebook look with grid lines.
  - **Sunset**: Warm orange and purple gradients.
- **Animations**: Smooth cell selection, victory effects, and menu transitions.
- **Battery Saver Mode**: Reduces animations and uses pure black for OLED screens to save power.

### 📊 Statistics & Progression
- **Detailed Stats**: Track games played, win rate, best times, and average times for each difficulty.
- **Progress Charts**: Visual graphs to see your improvement over time.
- **Game History**: Resume your last game exactly where you left off.

### 🌍 Localization
- **Multi-language Support**: English, Turkish (Türkçe), Arabic (العربية), Chinese (中文).

## How to Play

1.  **Objective**: Fill the 9x9 grid with digits so that each column, each row, and each of the nine 3x3 sub-grids that compose the grid contain all of the digits from 1 to 9.
2.  **Controls**: Tap a cell to select it, then tap a number on the keypad to fill it.
3.  **Notes**: Toggle "Note Mode" (Pencil icon) to write small candidates in a cell.
4.  **Winning**: Complete the grid without mistakes!

## Screenshots

*(Screenshots to be added)*

## Installation

### Android
1.  Download the latest APK from the releases page.
2.  Install on your Android device.

### Build from Source
To build the project yourself, ensure you have Flutter installed.

```bash
# Clone the repository
git clone https://github.com/yourusername/sudoku_master.git

# Navigate to the project directory
cd sudoku_master

# Get dependencies
flutter pub get

# Run the app
flutter run
```

## Technologies Used
- **Flutter & Dart**: Core framework.
- **Riverpod**: State management.
- **Freezed**: Data class generation.
- **FL Chart**: Statistical graphs.
- **Flutter Animate**: UI animations.
- **Shared Preferences**: Local data persistence.
- **Vibration**: Haptic feedback.

## License
This project is licensed under the MIT License.
