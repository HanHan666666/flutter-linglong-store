import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/core/i18n/l10n/app_localizations.dart';
import 'package:linglong_store/presentation/widgets/app_card.dart';
import 'package:linglong_store/presentation/widgets/install_button.dart';

import '../../../test_utils.dart';

void main() {
  group('AppCard state handling', () {
    testWidgets('目录中大字号、长文案和安装按钮可共存，点击按钮只执行主操作', (tester) async {
      GlobalKey? source;
      var details = 0;
      await tester.pumpWidget(
        createTestApp(
          MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(1.8)),
            child: Center(
              child: SizedBox(
                width: 288,
                height: 106,
                child: AppCard(
                  type: AppCardType.grid,
                  appId: 'test',
                  name: '很长很长的应用名称',
                  description: '用于检查截断和提示的说明文字',
                  buttonState: InstallButtonState.notInstalled,
                  onTap: () => details++,
                  onPrimaryPressed: (key) => source = key,
                ),
              ),
            ),
          ),
        ),
      );
      final l10n = AppLocalizations.of(tester.element(find.byType(AppCard)))!;
      expect(tester.takeException(), isNull);
      await tester.tap(find.text(l10n.install));
      await tester.pump();
      expect(details, 0);
      expect(source!.currentContext!.size, const Size.square(52));
      await tester.tap(find.text('很长很长的应用名称'));
      expect(details, 1);
    });

    testWidgets('disables primary button when state is pending', (
      tester,
    ) async {
      await tester.pumpWidget(
        createTestApp(
          const AppCard(
            appId: 'org.example.app',
            name: 'Example',
            description: 'Example description',
            buttonState: InstallButtonState.pending,
          ),
        ),
      );

      final button = tester.widget<FilledButton>(find.byType(FilledButton));

      expect(find.text('等待安装'), findsOneWidget);
      expect(button.onPressed, isNull);
    });

    testWidgets('shows loading state and disables button when installing', (
      tester,
    ) async {
      await tester.pumpWidget(
        createTestApp(
          const AppCard(
            appId: 'org.example.app',
            name: 'Example',
            description: 'Example description',
            buttonState: InstallButtonState.installing,
            progress: 0.4,
            isInstalling: true,
          ),
        ),
      );

      final button = tester.widget<FilledButton>(find.byType(FilledButton));

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(button.onPressed, isNull);
    });

    testWidgets('passes the icon source key to the primary action callback', (
      tester,
    ) async {
      GlobalKey? capturedSourceKey;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: AppCard(
              appId: 'org.example.app',
              name: 'Example',
              description: 'Example description',
              buttonState: InstallButtonState.notInstalled,
              onPrimaryPressed: (sourceKey) {
                capturedSourceKey = sourceKey;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      expect(capturedSourceKey, isNotNull);
      expect(capturedSourceKey!.currentContext, isNotNull);
    });

    testWidgets(
      'passes the icon source key from the outlined primary button branch',
      (tester) async {
        GlobalKey? capturedSourceKey;

        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('zh'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: AppCard(
                appId: 'org.example.app',
                name: 'Example',
                description: 'Example description',
                buttonState: InstallButtonState.installed,
                onPrimaryPressed: (sourceKey) {
                  capturedSourceKey = sourceKey;
                },
              ),
            ),
          ),
        );

        await tester.tap(find.byType(OutlinedButton));
        await tester.pump();

        expect(capturedSourceKey, isNotNull);
        expect(capturedSourceKey!.currentContext, isNotNull);
      },
    );
  });
}
