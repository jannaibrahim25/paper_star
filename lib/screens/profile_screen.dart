import 'package:flutter/material.dart';
import '../theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
                'Profile',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppColors.inkBrown,
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Avatar section
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.starGlow,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.starYellow,
                          width: 3,
                        ),
                      ),
                      child: const Icon(
                        Icons.star_rounded,
                        size: 50,
                        color: AppColors.starYellow,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Star Crafter',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.inkBrown,
                      ),
                    ),
                    const Text(
                      'Level 1',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.warmGray,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Stats
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.warmWhite,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(label: 'Stars Made', value: '0'),
                    _StatItem(label: 'Templates', value: '0'),
                    _StatItem(label: 'Friends', value: '0'),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Avatar shop teaser
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.lavender.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.storefront_rounded,
                      color: AppColors.lavender,
                      size: 40,
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Avatar Shop',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.inkBrown,
                            ),
                          ),
                          Text(
                            'Spend stars on cute avatars!',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.warmGray,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.warmGray,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.inkBrown,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.warmGray,
          ),
        ),
      ],
    );
  }
}