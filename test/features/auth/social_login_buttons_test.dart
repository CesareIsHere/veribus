import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:veribus/features/auth/components/social_login_buttons.dart';
import 'package:veribus/l10n/gen/app_localizations.dart';

void main() {
  Future<void> pumpButtons(WidgetTester tester) => tester.pumpWidget(
    const ProviderScope(
      child: MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SocialLoginButtons()),
      ),
    ),
  );

  const variant = TargetPlatformVariant({TargetPlatform.android, TargetPlatform.iOS, TargetPlatform.macOS});

  // Google everywhere; Apple only where it is native (iOS, macOS): on Android it would need an OAuth Services ID.
  testWidgets('Google on every platform, Apple on iOS and macOS', (tester) async {
    await pumpButtons(tester);

    expect(find.text('Continue with Google'), findsOneWidget);
    final apple = defaultTargetPlatform != TargetPlatform.android;
    expect(find.text('Continue with Apple'), apple ? findsOneWidget : findsNothing);
  }, variant: variant);
}
