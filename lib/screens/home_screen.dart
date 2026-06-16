import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/star_bank.dart';
import 'star_counter_screen.dart';
import 'template_screen.dart';
import 'discover_screen.dart';
import 'community_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  int _totalStars = 0;
  
  final List<Widget> _screens = [];
  
  @override
  void initState() {
    super.initState();
    _screens.addAll([
      StarCounterScreen(onStarsAdded: _addStars),
      const TemplateScreen(),
      const DiscoverScreen(),
      const CommunityScreen(),
      const ProfileScreen(),
    ]);
  }
  
  void _addStars(int count) {
    setState(() {
      _totalStars += count;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _screens[_currentIndex],
          
          // Star bank overlay
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            right: 16,
            child: StarBank(starCount: _totalStars),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.warmWhite,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.star_rounded, 'Count'),
                _buildNavItem(1, Icons.brush_rounded, 'Create'),
                _buildNavItem(2, Icons.auto_awesome, 'Discover'),
                _buildNavItem(3, Icons.people_rounded, 'Community'),
                _buildNavItem(4, Icons.person_rounded, 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    
    return GestureDetector(
      onTap: () {
        setState(() => _currentIndex = index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected 
              ? AppColors.cloverGreen.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected 
                  ? AppColors.cloverGreen 
                  : AppColors.warmGray,
              size: 24,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: isSelected 
                    ? AppColors.cloverGreen 
                    : AppColors.warmGray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}