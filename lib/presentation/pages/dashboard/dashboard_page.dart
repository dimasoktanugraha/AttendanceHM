import 'package:flutter/material.dart';

import '../../../common/colors.dart';
import '../../../l10n/app_localizations.dart';
import '../history/history_page.dart';
import '../home/home_page.dart';
import '../setting/setting_page.dart';

class DashboardPage extends StatefulWidget {
  final int currentTab;
  const DashboardPage({super.key, required this.currentTab});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late int _selectedIndex;
  final List<Widget> _pages = [
    const HomePage(),
    const HistoryPage(),
    const SettingPage(),
  ];

  void _onItemTapped(int index) {
    _selectedIndex = index;
    setState(() {});
  }

  @override
  void initState() {
    _selectedIndex = widget.currentTab;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: AppColors.grey),
            activeIcon: Icon(Icons.home, color: AppColors.primary),
            label: strings.navHome,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history, color: AppColors.grey),
            activeIcon: Icon(Icons.history, color: AppColors.primary),
            label: strings.navHistory,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: AppColors.grey),
            activeIcon: Icon(Icons.settings, color: AppColors.primary),
            label: strings.navSetting,
          ),
        ],
      ),
    );
  }
}
