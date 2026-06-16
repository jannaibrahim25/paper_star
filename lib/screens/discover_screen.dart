import 'package:flutter/material.dart';
import '../theme.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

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
                'Discover',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppColors.inkBrown,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Tabs
              DefaultTabController(
                length: 2,
                child: Expanded(
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.warmWhite,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const TabBar(
                          labelColor: AppColors.cloverGreen,
                          unselectedLabelColor: AppColors.warmGray,
                          indicatorColor: AppColors.cloverGreen,
                          tabs: [
                            Tab(text: 'Craft Ideas'),
                            Tab(text: 'Paper Supplies'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: TabBarView(
                          children: [
                            _buildCraftIdeas(),
                            _buildPaperSupplies(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCraftIdeas() {
    final ideas = [
      {'title': 'Star Jar Decoration', 'difficulty': 'Easy'},
      {'title': 'Star Mobile', 'difficulty': 'Medium'},
      {'title': 'Star Garland', 'difficulty': 'Easy'},
      {'title': 'Star Gift Box Filler', 'difficulty': 'Easy'},
    ];
    
    return ListView.builder(
      itemCount: ideas.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          color: AppColors.warmWhite,
          child: ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.starGlow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.lightbulb_outline,
                color: AppColors.honeyGold,
              ),
            ),
            title: Text(
              ideas[index]['title']!,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.inkBrown,
              ),
            ),
            subtitle: Text(
              ideas[index]['difficulty']!,
              style: const TextStyle(color: AppColors.warmGray),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.warmGray,
            ),
          ),
        );
      },
    );
  }

  Widget _buildPaperSupplies() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_bag_outlined,
            size: 60,
            color: AppColors.warmGray.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          const Text(
            'Paper supplies coming soon!',
            style: TextStyle(color: AppColors.warmGray),
          ),
        ],
      ),
    );
  }
}