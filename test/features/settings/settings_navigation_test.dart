import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sharez/features/settings/view/settings_page.dart';
import 'package:flutter_sharez/shared/widget/connection_status_banner.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../helpers/pump_full_app.dart';

/// A page you cannot leave is a dead end: settings has to be leavable with a
/// control in its header and with Escape, on desktop and on a phone.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<PumpedApp> openSettings(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final app = await pumpFullApp(tester);
    await app.tap(find.byIcon(LucideIcons.settings).first);
    expect(find.byType(SettingsPage), findsOneWidget);
    return app;
  }

  testWidgets('the header back control leaves settings on a desktop window',
      (tester) async {
    final app = await openSettings(tester, const Size(1440, 900));
    final back = find.byKey(const ValueKey(SettingsPage.backButtonKey));
    expect(back, findsOneWidget);
    await app.tap(back);
    expect(find.byType(SettingsPage), findsNothing);
  });

  testWidgets('the header back control leaves settings on a phone window',
      (tester) async {
    final app = await openSettings(tester, const Size(390, 844));
    final back = find.byKey(const ValueKey(SettingsPage.backButtonKey));
    expect(back, findsOneWidget);
    await app.tap(back);
    expect(find.byType(SettingsPage), findsNothing);
  });

  testWidgets('escape leaves settings', (tester) async {
    final app = await openSettings(tester, const Size(1440, 900));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await app.settle(20);
    expect(find.byType(SettingsPage), findsNothing);
  });

  testWidgets('the back control is visible, not hidden under the status banner',
      (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    // No local network, so the banner is on screen while settings is open.
    final app = await pumpFullApp(tester, lanAddresses: const []);
    await app.tap(find.byIcon(LucideIcons.settings).first);

    final back = find.byKey(const ValueKey(SettingsPage.backButtonKey));
    expect(back, findsOneWidget);
    final backRect = tester.getRect(back);
    final bannerRect = tester.getRect(
      find.byKey(const ValueKey(ConnectionStatusBanner.messageKey)),
    );
    expect(bannerRect.overlaps(backRect), isFalse);
    expect(backRect.top, greaterThanOrEqualTo(bannerRect.bottom));

    await app.tap(back);
    expect(find.byType(SettingsPage), findsNothing);
  });
}
