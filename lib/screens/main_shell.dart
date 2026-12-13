import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_container.dart';
import 'about_screen.dart';
import 'admin_dashboard_screen.dart';
import 'contact_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const _navItems = [
    (label: 'Beranda', icon: Icons.home_rounded),
    (label: 'About', icon: Icons.info_rounded),
    (label: 'Contact', icon: Icons.contact_phone_rounded),
  ];

  void _onSelectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 700;

    final pages = [
      HomeScreen(onNavigateTab: _onSelectTab),
      const AboutScreen(),
      const ContactScreen(),
    ];

    return Scaffold(
      backgroundColor: isDesktop ? const Color(0xFFEAF3ED) : AppColors.background,
      appBar: isDesktop ? _buildDesktopTopNav(context, provider) : null,
      body: ResponsiveMobileFrame(
        showFrameDecoration: isDesktop,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: KeyedSubtree(
            key: ValueKey(_selectedIndex),
            child: pages[_selectedIndex],
          ),
        ),
      ),
      bottomNavigationBar: isDesktop
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _onSelectTab,
              backgroundColor: Colors.white,
              indicatorColor: AppColors.accentSoft,
              destinations: _navItems
                  .map(
                    (item) => NavigationDestination(
                      icon: Icon(item.icon, color: AppColors.textSecondary),
                      selectedIcon: Icon(item.icon, color: AppColors.primary),
                      label: item.label,
                    ),
                  )
                  .toList(),
            ),
    );
  }

  PreferredSizeWidget _buildDesktopTopNav(
    BuildContext context,
    AppProvider provider,
  ) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      titleSpacing: 24,
      shape: const Border(bottom: BorderSide(color: AppColors.border)),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.eco_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'DESA DIGITAL',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 17,
              color: AppColors.primaryDark,
              letterSpacing: 0.4,
            ),
          ),
          const Spacer(),
          ...List.generate(_navItems.length, (i) {
            final item = _navItems[i];
            final active = _selectedIndex == i;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton.icon(
                onPressed: () => _onSelectTab(i),
                icon: Icon(
                  item.icon,
                  size: 18,
                  color: active ? AppColors.primary : AppColors.textSecondary,
                ),
                label: Text(
                  item.label,
                  style: TextStyle(
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: active ? AppColors.primary : AppColors.textSecondary,
                  ),
                ),
                style: TextButton.styleFrom(
                  backgroundColor:
                      active ? AppColors.accentSoft : Colors.transparent,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(width: 10),
          if (provider.isAdmin)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    AppRoutes.smoothRoute(const AdminDashboardScreen()),
                  );
                },
                icon: const Icon(Icons.admin_panel_settings_rounded, size: 18),
                label: const Text('Admin'),
              ),
            ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                AppRoutes.smoothRoute(const ProfileScreen()),
              );
            },
            icon: const Icon(Icons.person_rounded, size: 18),
            label: Text(
              provider.isLoggedIn ? provider.currentUser!.name.split(' ').first : 'Masuk',
            ),
          ),
        ],
      ),
    );
  }
}
