import 'package:flutter/material.dart';
import '../theme.dart';

class StarBank extends StatelessWidget {
  final int starCount;
  
  const StarBank({
    super.key,
    required this.starCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.warmWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.honeyGold,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.star_rounded,
            color: AppColors.starYellow,
            size: 20,
          ),
          const SizedBox(width: 6),
          Text(
            '$starCount',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.inkBrown,
            ),
          ),
        ],
      ),
    );
  }
}