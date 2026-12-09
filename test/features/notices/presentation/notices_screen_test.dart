import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ten_min/app/app.dart';
import 'package:ten_min/core/l10n/app_locales.dart';
import 'package:ten_min/core/storage/shared_preferences_provider.dart';
import 'package:ten_min/features/notices/domain/notice_repository.dart';
import 'package:ten_min/features/notices/presentation/widgets/notice_card.dart';
import 'package:ten_min/features/notices/presentation/widgets/skeleton_list.dart';

import '../../../helpers/fake_notice_repository.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    EasyLocalization.logger.enableBuildModes = [];
    await EasyLocalization.ensureInitialized();
  });

  /// Pumps the real app (theme, router, translations) on top of [repo].
  Future<void> pumpApp(WidgetTester tester, FakeNoticeRepository repo) async {
    final prefs = await SharedPreferences.getInstance();
    // Built on the real clock: translations load from the asset bundle with
    // real I/O, which a widget test's fake clock never finishes.
    await tester.runAsync(() async {
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: AppLocales.supported,
          fallbackLocale: AppLocales.en,
          startLocale: AppLocales.en,
          saveLocale: false,
          useOnlyLangCode: true,
          path: AppLocales.path,
          child: ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(prefs),
              noticeRepositoryProvider.overrideWithValue(repo),
            ],
            child: const NoticeApp(),
          ),
        ),
      );
      for (var i = 0; i < 50 && find.byType(Scaffold).evaluate().isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }
    });
    expect(find.byType(Scaffold), findsOneWidget, reason: 'app never drew');
  }

  testWidgets('shows skeletons while loading, then the notices', (
    tester,
  ) async {
    final repo = FakeNoticeRepository([testNotice('n1')])
      ..loadGate = Completer<void>();
    await pumpApp(tester, repo);

    expect(find.byType(SkeletonList), findsOneWidget);
    expect(find.text('Title n1'), findsNothing);

    repo.loadGate!.complete();
    await tester.pumpAndSettle();

    expect(find.byType(SkeletonList), findsNothing);
    expect(find.text('Title n1'), findsOneWidget);
  });

  testWidgets('shows the empty state when there are no notices', (
    tester,
  ) async {
    await pumpApp(tester, FakeNoticeRepository([]));
    await tester.pumpAndSettle();

    expect(find.text('No notices yet'), findsOneWidget);
    expect(find.text('Mark all read'), findsNothing);
  });

  testWidgets('shows a friendly error with Retry, and Retry recovers', (
    tester,
  ) async {
    final repo = FakeNoticeRepository([testNotice('n1')])..failLoads = true;
    await pumpApp(tester, repo);
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.textContaining('Exception'), findsNothing);

    repo.failLoads = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Title n1'), findsOneWidget);
  });

  testWidgets('the Unread filter says "You\'re all caught up" when empty', (
    tester,
  ) async {
    await pumpApp(
      tester,
      FakeNoticeRepository([testNotice('n1', isRead: true)]),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();

    expect(find.text("You're all caught up"), findsOneWidget);
  });

  testWidgets('unread is marked with text, not colour alone', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpApp(
      tester,
      FakeNoticeRepository([testNotice('n1'), testNotice('n2', isRead: true)]),
    );
    await tester.pumpAndSettle();

    expect(find.text('New'), findsOneWidget);
    // The card reads as one node, e.g. "Title n1, 2 h ago · General,
    // Unread"; only the unread card says "Unread".
    expect(
      find.descendant(
        of: find.byType(NoticeCard),
        matching: find.bySemanticsLabel(RegExp(r'\bUnread\b')),
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('tapping a notice opens it in place and counts the badge '
      'down at once', (tester) async {
    final repo = FakeNoticeRepository([testNotice('n1'), testNotice('n2')]);
    await pumpApp(tester, repo);
    await tester.pumpAndSettle();

    Finder badge(String count) =>
        find.descendant(of: find.byType(Badge), matching: find.text(count));
    expect(badge('2'), findsOneWidget);
    expect(find.text('Body n1'), findsNothing);

    await tester.tap(find.text('Title n1'));
    await tester.pumpAndSettle();

    expect(find.text('Body n1'), findsOneWidget);
    expect(badge('1'), findsOneWidget);
    expect(find.text('New'), findsOneWidget, reason: 'only n2 is unread');
    expect(repo.calls, ['read:n1']);
  });

  testWidgets('an open notice with a link shows the attachment chip', (
    tester,
  ) async {
    await pumpApp(
      tester,
      FakeNoticeRepository([
        testNotice('n1', link: 'https://example.com/routine'),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Attachment'), findsNothing);
    await tester.tap(find.text('Title n1'));
    await tester.pumpAndSettle();

    expect(find.text('Attachment · example.com'), findsOneWidget);
  });
}
