import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/../../core/constants/app_colors.dart';
import './../../statistik/statistik_screen.dart';
import '../../nutrisi/nutrisi_screen.dart';
import '../../profil/profil_screen.dart';
import '../widgets/home_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  static const List<Widget> _pages = [
    HomeTab(),
    StatistikScreen(),
    NutrisiScreen(),
    SetupProfilScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: AppColors.background,
        // AppBar hanya muncul di tab Home — tab lain punya header sendiri
        appBar: _currentIndex == 0 ? _buildAppBar() : null,
        body: IndexedStack(index: _currentIndex, children: _pages),
        floatingActionButton: _buildFab(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: _buildBottomNav(),
      ),
    );
  }

  // ── App Bar ───────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: 66,
      surfaceTintColor: Colors.transparent,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1, color: AppColors.divider),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Let's track your nutrition,",
            style: TextStyle(fontSize: 12, color: AppColors.textMuted, fontWeight: FontWeight.w500),
          ),
          const Text(
            'Sarah 👋',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary, letterSpacing: -0.4),
          ),
        ],
      ),
      actions: [
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/cart'),
          child: Container(
            margin: const EdgeInsets.only(right: 6),
            width: 40, height: 40,
            decoration: BoxDecoration(color: AppColors.primarySplash, shape: BoxShape.circle),
            child: const Icon(Icons.shopping_bag_outlined, color: AppColors.primary, size: 20),
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/profile'),
          child: Container(
            margin: const EdgeInsets.only(right: 16),
            child: const CircleAvatar(
              radius: 19,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=sarah'),
            ),
          ),
        ),
      ],
    );
  }

  // ── FAB (Scan) ────────────────────────────────────────────────────────────
  Widget _buildFab() {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/scan'),
      child: Container(
        width: 60, height: 60,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.45), blurRadius: 18, offset: const Offset(0, 7))],
        ),
        child: const Icon(Icons.document_scanner_rounded, color: Colors.white, size: 26),
      ),
    );
  }

  // ── Bottom Navigation ─────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 10,
      color: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 10,
      shadowColor: AppColors.cardShadow,
      child: SizedBox(
        height: 62,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(activeIcon: Icons.home_rounded,            inactiveIcon: Icons.home_outlined,            label: 'Home',     index: 0, current: _currentIndex, onTap: (i) => setState(() => _currentIndex = i)),
            _NavItem(activeIcon: Icons.bar_chart_rounded,       inactiveIcon: Icons.bar_chart_outlined,       label: 'Statistik',index: 1, current: _currentIndex, onTap: (i) => setState(() => _currentIndex = i)),
            const SizedBox(width: 50),
            _NavItem(activeIcon: Icons.restaurant_menu_rounded, inactiveIcon: Icons.restaurant_menu_outlined, label: 'Nutrisi',  index: 2, current: _currentIndex, onTap: (i) => setState(() => _currentIndex = i)),
            _NavItem(activeIcon: Icons.person_rounded,          inactiveIcon: Icons.person_outline_rounded,   label: 'Profil',   index: 3, current: _currentIndex, onTap: (i) => setState(() => _currentIndex = i)),
          ],
        ),
      ),
    );
  }
}

// ── Nav Item ──────────────────────────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData activeIcon, inactiveIcon;
  final String   label;
  final int      index, current;
  final ValueChanged<int> onTap;

  const _NavItem({required this.activeIcon, required this.inactiveIcon, required this.label, required this.index, required this.current, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isActive = current == index;
    return InkWell(
      onTap: () => onTap(index),
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Dot indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: isActive ? 20 : 0,
              height: 3,
              margin: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2)),
            ),
            Icon(isActive ? activeIcon : inactiveIcon, color: isActive ? AppColors.primary : AppColors.textMuted, size: 22),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(fontSize: 9, fontWeight: isActive ? FontWeight.w700 : FontWeight.w500, color: isActive ? AppColors.primary : AppColors.textMuted)),
          ],
        ),
      ),
    );
  }
}