import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../src/core/controller/theme_cubit.dart';
import '../../auth/presentation/controller/session_cubit.dart';

/// TEMPORARY: proves session restore, refresh and sign-out work.
/// The tab shell (Events / Resources / Mitigated / Reports / Sessions)
/// replaces it.
class LegacyHomeScreen extends StatelessWidget {
  const LegacyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SessionCubit>().state;
    final user = state is SessionAuthenticated ? state.user : null;
    return Scaffold(
      appBar: AppBar(
        title: const Text('CYROXEN'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: context.read<ThemeCubit>().toggle,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(user?.email ?? ''),
            Text(user?.role.name ?? ''),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: context.read<SessionCubit>().signOut,
              child: const Text('Sign out'),
            ),
          ],
        ),
      ),
    );
  }
}
