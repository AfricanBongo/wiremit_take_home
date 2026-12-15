import 'package:common_ui/common_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('CommonAmountDisplay golden', () {
    Widget buildSubject({required ThemeData theme}) {
      return MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 360,
              child: Padding(
                padding: EdgeInsets.all(CommonDimens.pScreen),
                child: CommonAmountDisplay(
                  amount: 124050,
                  onRefreshPressed: () {},
                  onSendPressed: () {},
                  onDepositPressed: () {},
                ),
              ),
            ),
          ),
        ),
      );
    }

    testWidgets('matches golden in light theme', (tester) async {
      await tester.pumpWidget(buildSubject(theme: CommonTheme.light));
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(CommonAmountDisplay),
        matchesGoldenFile('goldens/common_amount_display_light.png'),
      );
    });

    testWidgets('matches golden in dark theme', (tester) async {
      await tester.pumpWidget(buildSubject(theme: CommonTheme.dark));
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(CommonAmountDisplay),
        matchesGoldenFile('goldens/common_amount_display_dark.png'),
      );
    });
  });
}
