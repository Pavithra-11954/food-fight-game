import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../models/food_cell_model.dart';
import '../widgets/food_cell_widget.dart';
import 'game_over_screen.dart';

class GameScreen extends StatefulWidget {
  final int gridSize;
  const GameScreen({super.key, required this.gridSize});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<FoodCellModel> _cells;
  final Random _random = Random();

  int playerScore = 0;
  int aiScore = 0;
  bool isPlayerTurn = true;
  bool isBusy = false; // blocks taps while AI "thinks"
  bool gameEnded = false;

  @override
  void initState() {
    super.initState();
    _generateGrid();
  }

  void _generateGrid() {
    final int totalCells = widget.gridSize * widget.gridSize;
    final foods = FoodPool.all;
    _cells = List.generate(totalCells, (index) {
      final food = foods[_random.nextInt(foods.length)];
      return FoodCellModel(emoji: food['emoji'], points: food['points']);
    });
  }

  void _onCellTap(int index) {
    if (isBusy || gameEnded) return;
    if (!isPlayerTurn) return;
    final cell = _cells[index];
    if (cell.isPicked) return;

    setState(() {
      cell.isPicked = true;
      cell.pickedByPlayer = true;
      playerScore += cell.points;
      isPlayerTurn = false;
    });

    _checkGameEnd();
    if (!gameEnded) {
      _scheduleAiMove();
    }
  }

  void _scheduleAiMove() {
    setState(() => isBusy = true);
    Future.delayed(const Duration(milliseconds: 650), () {
      if (!mounted) return;
      _aiMove();
    });
  }

  void _aiMove() {
    // AI strategy: pick the highest-value remaining cell (greedy),
    // with a small chance of a random move to keep things human-like.
    final available = <int>[
      for (int i = 0; i < _cells.length; i++)
        if (!_cells[i].isPicked) i
    ];
    if (available.isEmpty) return;

    int chosenIndex;
    if (_random.nextDouble() < 0.15) {
      chosenIndex = available[_random.nextInt(available.length)];
    } else {
      chosenIndex = available.reduce(
        (a, b) => _cells[a].points >= _cells[b].points ? a : b,
      );
    }

    setState(() {
      _cells[chosenIndex].isPicked = true;
      _cells[chosenIndex].pickedByPlayer = false;
      aiScore += _cells[chosenIndex].points;
      isPlayerTurn = true;
      isBusy = false;
    });

    _checkGameEnd();
  }

  void _checkGameEnd() {
    final allPicked = _cells.every((c) => c.isPicked);
    if (allPicked && !gameEnded) {
      gameEnded = true;
      Future.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => GameOverScreen(
              playerScore: playerScore,
              aiScore: aiScore,
              gridSize: widget.gridSize,
            ),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF6B35),
        title: Text('Food Fight ${widget.gridSize}×${widget.gridSize}'),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildScoreboard(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: widget.gridSize,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4,
                    ),
                    itemCount: _cells.length,
                    itemBuilder: (context, index) {
                      return FoodCellWidget(
                        cell: _cells[index],
                        onTap: () => _onCellTap(index),
                      );
                    },
                  );
                },
              ),
            ),
          ),
          _buildTurnIndicator(),
        ],
      ),
    );
  }

  Widget _buildScoreboard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _scoreTile('🧑 You', playerScore, const Color(0xFF2ECC71)),
          Container(width: 1, height: 36, color: Colors.grey.shade300),
          _scoreTile('🤖 AI', aiScore, const Color(0xFFE74C3C)),
        ],
      ),
    );
  }

  Widget _scoreTile(String label, int score, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.black54)),
        const SizedBox(height: 4),
        Text(
          '$score',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }

  Widget _buildTurnIndicator() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      color: isPlayerTurn ? const Color(0xFF2ECC71) : const Color(0xFFE74C3C),
      child: Text(
        isPlayerTurn ? 'Your Turn — Pick a food! 🍽️' : 'AI is choosing... 🤖',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}
