import 'package:flutter/material.dart';
import '../models/food_cell_model.dart';

class FoodCellWidget extends StatelessWidget {
  final FoodCellModel cell;
  final VoidCallback? onTap;

  const FoodCellWidget({super.key, required this.cell, this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool picked = cell.isPicked;
    Color bgColor;
    Color borderColor;

    if (!picked) {
      bgColor = Colors.white;
      borderColor = const Color(0xFFFFC93C);
    } else if (cell.pickedByPlayer) {
      bgColor = const Color(0xFFB9F6CA);
      borderColor = const Color(0xFF2ECC71);
    } else {
      bgColor = const Color(0xFFFFCDD2);
      borderColor = const Color(0xFFE74C3C);
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: picked
              ? []
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: picked
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(cell.emoji, style: const TextStyle(fontSize: 18)),
                  Text(
                    '+${cell.points}',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: cell.pickedByPlayer
                          ? const Color(0xFF1B5E20)
                          : const Color(0xFFB71C1C),
                    ),
                  ),
                ],
              )
            : const Text('❓', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
