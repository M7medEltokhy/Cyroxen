import 'dart:async';

import 'package:cyroxen/feature/home/data/home_mock_data.dart';
import 'package:cyroxen/feature/home/data/repositories/mobile_feed_repository.dart';
import 'package:cyroxen/feature/home/presentation/controller/home_feed_cubit.dart';
import 'package:cyroxen/feature/home/presentation/tabs/dashboard_tab.dart';
import 'package:cyroxen/feature/home/presentation/tabs/mitigated_tab.dart';
import 'package:cyroxen/feature/home/presentation/tabs/reports_tab.dart';
import 'package:cyroxen/feature/home/presentation/tabs/resources_tab.dart';
import 'package:cyroxen/feature/home/presentation/widgets/alerts_actions_chart.dart';
import 'package:cyroxen/feature/home/presentation/widgets/app_chrome.dart';
import 'package:cyroxen/src/core/theme/app_themes.dart';
import 'package:cyroxen/src/core/widgets/empty_state_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skeletonizer/skeletonizer.dart';

class _FakeMobileFeedRepository implements MobileFeedRepository {
  Completer<void>? gate;
  int dashboardCalls = 0;
  int threatsCalls = 0;
  int reportsCalls = 0;
  int resourcesCalls = 0;
  final List<({int logId, bool quarantine})> quarantineCalls = [];

  bool threatHandled = false;

  @override
  Future<DashboardFeed> dashboard() async {
    dashboardCalls++;
    if (gate != null) await gate!.future;
    return const DashboardFeed(
      alertsToday: 12,
      actionsToday: 7,
      windowLabel: '10-12 UTC',
      bins: HomeMockData.bins,
      events: HomeMockData.timelineEvents,
    );
  }

  @override
  Future<List<Threat>> threats({int limit = 20}) async {
    threatsCalls++;
    if (gate != null) await gate!.future;
    return [
      Threat(
        logId: 42,
        title: 'Lateral movement blocked',
        host: 'FIN-SRV-02',
        severity: 'high',
        handled: threatHandled,
        detectedAt: '11:20:00',
        aiLabel: 'AI Agent',
      ),
    ];
  }

  @override
  Future<void> setQuarantine(int logId, {required bool quarantine}) async {
    quarantineCalls.add((logId: logId, quarantine: quarantine));
    threatHandled = quarantine;
  }

  @override
  Future<List<ReportSummary>> reports() async {
    reportsCalls++;
    if (gate != null) await gate!.future;
    return HomeMockData.reports;
  }

  @override
  Future<ResourceFeed> resources() async {
    resourcesCalls++;
    if (gate != null) await gate!.future;
    return const ResourceFeed(
      operationalServices: 4,
      monitoredResources: 4,
      metrics: HomeMockData.resources,
    );
  }
}

void _usePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Widget _wrap({required HomeFeedCubit cubit, required Widget child}) {
  return BlocProvider.value(
    value: cubit,
    child: ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (_, _) => MaterialApp(
        theme: AppThemes.dark,
        home: child,
      ),
    ),
  );
}

Finder _findSkeletonizer() => find.byWidgetPredicate((w) => w is Skeletonizer);

void main() {
  testWidgets('Home tabs enable Skeletonizer while loading and disable after', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    final repo = _FakeMobileFeedRepository()..gate = Completer<void>();
    final cubit = HomeFeedCubit(repo);
    addTearDown(cubit.close);

    // Start loading (stays pending on gate).
    final loadFuture = cubit.load();

    for (final tab in const [
      DashboardTab(),
      ResourcesTab(),
      MitigatedTab(),
      ReportsTab(),
    ]) {
      await tester.pumpWidget(_wrap(cubit: cubit, child: tab));
      await tester.pump();
      final skeletonizer = tester.widget<Skeletonizer>(_findSkeletonizer());
      expect(skeletonizer.enabled, isTrue, reason: '$tab should skeletonize');
    }

    // Complete loading.
    repo.gate!.complete();
    await loadFuture;
    await tester.pump();

    expect(repo.dashboardCalls, 1);
    expect(repo.threatsCalls, 1);
    expect(repo.reportsCalls, 1);
    expect(repo.resourcesCalls, 1);

    await tester.pumpWidget(_wrap(cubit: cubit, child: const MitigatedTab()));
    await tester.pump();
    final skeletonizer = tester.widget<Skeletonizer>(_findSkeletonizer());
    expect(skeletonizer.enabled, isFalse);
  });

  testWidgets('MitigatedTab triggers quarantine endpoint when button tapped', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    final repo = _FakeMobileFeedRepository();
    final cubit = HomeFeedCubit(repo);
    addTearDown(cubit.close);

    await cubit.load();
    await tester.pumpWidget(_wrap(cubit: cubit, child: const MitigatedTab()));
    await tester.pump();

    expect(find.text('Quarantine host'), findsOneWidget);
    await tester.tap(find.text('Quarantine host'));
    await tester.pumpAndSettle();

    expect(repo.quarantineCalls, [(logId: 42, quarantine: true)]);
    expect(find.text('Release host'), findsOneWidget);
  });

  testWidgets('AppTopBar triggers sign out from account menu', (tester) async {
    _usePhoneViewport(tester);
    var signedOut = false;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          theme: AppThemes.dark,
          home: Scaffold(
            body: AppTopBar(
              displayName: 'Jordan Doe',
              roleLabel: 'SOC Analyst',
              onToggleTheme: () {},
              onSignOut: () => signedOut = true,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.account_circle_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();

    expect(signedOut, isTrue);
  });

  testWidgets('Home tabs show EmptyStateView and refresh on empty payloads', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    final repo = _EmptyMobileFeedRepository();
    final cubit = HomeFeedCubit(repo);
    addTearDown(cubit.close);

    await cubit.load();

    for (final tab in const [
      DashboardTab(),
      ResourcesTab(),
      MitigatedTab(),
      ReportsTab(),
    ]) {
      await tester.pumpWidget(_wrap(cubit: cubit, child: tab));
      await tester.pumpAndSettle();
      expect(find.byType(EmptyStateView), findsOneWidget);
      expect(find.text('Refresh'), findsOneWidget);
      expect(tester.takeException(), isNull, reason: '$tab failed on empty');
    }

    await tester.tap(find.text('Refresh'));
    await tester.pumpAndSettle();
    expect(repo.loads, 2);
  });

  testWidgets('AlertsActionsChart renders cleanly when bins is empty', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          theme: AppThemes.dark,
          home: const Scaffold(
            body: AlertsActionsChart(bins: []),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}

class _EmptyMobileFeedRepository implements MobileFeedRepository {
  int loads = 0;

  @override
  Future<DashboardFeed> dashboard() async {
    loads++;
    return const DashboardFeed(
      alertsToday: 0,
      actionsToday: 0,
      windowLabel: 'no data',
      bins: [],
      events: [],
    );
  }

  @override
  Future<List<Threat>> threats({int limit = 20}) async => const [];

  @override
  Future<void> setQuarantine(int logId, {required bool quarantine}) async {}

  @override
  Future<List<ReportSummary>> reports() async => const [];

  @override
  Future<ResourceFeed> resources() async => const ResourceFeed(
    operationalServices: 1,
    monitoredResources: 1,
    metrics: [],
  );
}
