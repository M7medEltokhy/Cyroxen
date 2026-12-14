import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../src/core/controller/theme_cubit.dart';
import '../../../src/core/widgets/themed_scaffold.dart';
import '../../auth/domain/entities/auth_user.dart';
import '../../auth/presentation/controller/session_cubit.dart';
import 'controller/home_feed_cubit.dart';
import 'tabs/dashboard_tab.dart';
import 'tabs/mitigated_tab.dart';
import 'tabs/reports_tab.dart';
import 'tabs/resources_tab.dart';
import 'tabs/sessions_tab.dart';
import 'widgets/app_chrome.dart';

/// The authenticated shell: CYROXEN top bar, tab pages and the bottom
/// navigation (Events / Resources / Mitigated / Reports [+ Sessions]).
@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    // Pull the mobile feed once per session (mock-backed until the
    // backend is hosted; the repository falls back automatically).
    context.read<HomeFeedCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionCubit>().state;
    final user = session is SessionAuthenticated ? session.user : null;

    final roleLabel = switch (user?.role) {
      UserRole.analyst => 'SOC Analyst',
      UserRole.superAdmin => 'Super Admin',
      _ => 'Analyst',
    };

    final items = <BottomNavItem>[
      const BottomNavItem(icon: Icons.query_stats_rounded, label: 'Events'),
      const BottomNavItem(icon: Icons.memory_rounded, label: 'Resources'),
      const BottomNavItem(
        icon: Icons.verified_user_outlined,
        label: 'Mitigated',
      ),
      const BottomNavItem(icon: Icons.description_outlined, label: 'Reports'),
      if (user?.isSuperAdmin ?? false)
        const BottomNavItem(
          icon: Icons.account_circle_outlined,
          label: 'Sessions',
        ),
    ];

    // IndexedStack keeps each tab's scroll position alive.
    final pages = <Widget>[
      const DashboardTab(),
      const ResourcesTab(),
      const MitigatedTab(),
      const ReportsTab(),
      if (items.length == 5) const SessionsTab(),
    ];

    return ThemedScaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppTopBar(
              displayName: user?.displayName ?? user?.email ?? '',
              roleLabel: roleLabel,
              onToggleTheme: () => context.read<ThemeCubit>().toggle(),
              onSignOut: () => context.read<SessionCubit>().signOut(),
            ),
            Expanded(
              child: IndexedStack(index: _index.clamp(0, pages.length - 1), children: pages),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        items: items,
        selectedIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
