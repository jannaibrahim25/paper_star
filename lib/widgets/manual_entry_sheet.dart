import 'package:flutter/material.dart';
import '../theme.dart';
import 'whimsical_button.dart';

class ManualEntrySheet extends StatefulWidget {
  final Function(int) onConfirm;
  
  const ManualEntrySheet({
    super.key,
    required this.onConfirm,
  });

  @override
  State<ManualEntrySheet> createState() => _ManualEntrySheetState();
}

class _ManualEntrySheetState extends State<ManualEntrySheet> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.parchment,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.kraft,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              
              const SizedBox(height: 24),
              
              const Text(
                'How many stars did you make?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.inkBrown,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 32),
              
              // Counter
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _CounterButton(
                    icon: Icons.remove,
                    onPressed: () {
                      if (_count > 0) {
                        setState(() => _count--);
                      }
                    },
                  ),
                  
                  Container(
                    width: 120,
                    height: 120,
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: BoxDecoration(
                      color: AppColors.warmWhite,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.starYellow,
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '$_count',
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: AppColors.inkBrown,
                        ),
                      ),
                    ),
                  ),
                  
                  _CounterButton(
                    icon: Icons.add,
                    onPressed: () {
                      setState(() => _count++);
                    },
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Quick add buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [5, 10, 25, 50].map((amount) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _QuickAddChip(
                      amount: amount,
                      onPressed: () {
                        setState(() => _count += amount);
                      },
                    ),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 16),
              
              // Trust message
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.warmWhite,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite,
                      color: AppColors.rosyPink,
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'We trust you! ⭐',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.warmGray,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Add button
              WhimsicalButton(
                label: 'Add $_count Stars',
                icon: Icons.add_circle,
                color: _count > 0 
                    ? AppColors.cloverGreen 
                    : AppColors.warmGray,
                onPressed: _count > 0 
                    ? () => widget.onConfirm(_count)
                    : () {},
              ),
              
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  
  const _CounterButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.cream,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: AppColors.inkBrown,
          size: 28,
        ),
      ),
    );
  }
}

class _QuickAddChip extends StatelessWidget {
  final int amount;
  final VoidCallback onPressed;
  
  const _QuickAddChip({
    required this.amount,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.starGlow,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          '+$amount',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.inkBrown,
          ),
        ),
      ),
    );
  }
}