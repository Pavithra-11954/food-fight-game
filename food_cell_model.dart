/// Represents a single food cell on the game grid.
class FoodCellModel {
  final String emoji;
  final int points;
  bool isPicked;
  bool pickedByPlayer; // true = player, false = AI

  FoodCellModel({
    required this.emoji,
    required this.points,
    this.isPicked = false,
    this.pickedByPlayer = false,
  });
}

/// Pool of food emojis with associated point values.
/// Rare / high value foods appear less often, common ones more often.
class FoodPool {
  static const List<Map<String, dynamic>> _foods = [
    {'emoji': '🍎', 'points': 5},
    {'emoji': '🍌', 'points': 5},
    {'emoji': '🍇', 'points': 10},
    {'emoji': '🍕', 'points': 15},
    {'emoji': '🍔', 'points': 15},
    {'emoji': '🌭', 'points': 10},
    {'emoji': '🍟', 'points': 10},
    {'emoji': '🍩', 'points': 20},
    {'emoji': '🍰', 'points': 25},
    {'emoji': '🍦', 'points': 15},
    {'emoji': '🍫', 'points': 20},
    {'emoji': '🍓', 'points': 5},
    {'emoji': '🥑', 'points': 10},
    {'emoji': '🍉', 'points': 5},
    {'emoji': '🌮', 'points': 15},
    {'emoji': '🍿', 'points': 10},
    {'emoji': '🍪', 'points': 15},
    {'emoji': '🥐', 'points': 10},
    {'emoji': '🍒', 'points': 30}, // jackpot food
    {'emoji': '👑', 'points': 50}, // golden crown, rarest jackpot
  ];

  static List<Map<String, dynamic>> get all => _foods;
}
