import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/whimsical_button.dart';
import '../widgets/manual_entry_sheet.dart';

class StarCounterScreen extends StatelessWidget {
  final Function(int) onStarsAdded;
  
  const StarCounterScreen({
    super.key,
    required this.onStarsAdded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.cream,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              
              const Text(
                'Count Stars',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppColors.inkBrown,
                ),
              ),
              
              const Spacer(),
              
              // Illustration placeholder
              Center(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: AppColors.starGlow.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.stars_rounded,
                    size: 100,
                    color: AppColors.starYellow,
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              const Center(
                child: Text(
                  'How would you like to count?',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.warmGray,
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Buttons
              Center(
                child: Column(
                  children: [
                    WhimsicalButton(
                      label: 'Scan My Stars',
                      icon: Icons.camera_alt_rounded,
                      color: AppColors.cloverGreen,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Camera scanner coming soon!'),
                          ),
                        );
                      },
                    ),
                    
                    const SizedBox(height: 16),
                    
                    WhimsicalButton(
                      label: 'Enter Manually',
                      icon: Icons.edit_rounded,
                      color: AppColors.butterflyBlue,
                      onPressed: () {
                        _showManualEntry(context);
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  void _showManualEntry(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ManualEntrySheet(
        onConfirm: (count) {
          onStarsAdded(count);
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Added $count stars! ⭐'),
              backgroundColor: AppColors.cloverGreen,
            ),
          );
        },
      ),
    );
  }
}