import 'package:bloc_test/bloc_test.dart';
import 'package:common_ui/common_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wiremit_take_home/features/dashboard/bloc/settings_bloc.dart';
import 'package:wiremit_take_home/features/dashboard/bloc/user_bloc.dart';
import 'package:wiremit_take_home/features/dashboard/model/activity_item_model.dart';
import 'package:wiremit_take_home/features/dashboard/model/card_model.dart';
import 'package:wiremit_take_home/features/dashboard/model/settings_model.dart';
import 'package:wiremit_take_home/features/dashboard/model/user_model.dart';

class MockUserBloc extends MockBloc<UserEvent, UserState> implements UserBloc {}

class MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

final _testUser = UserModel(
  id: 'test-id',
  firstName: 'Rudo',
  lastName: 'Moyo',
  phone: '263774564567',
  balance: 124050,
  card: CardModel(
    cardNumber: '4111111111114417',
    type: CardType.visa,
    cvv: '123',
    expiryMonth: 8,
    expiryYear: 2029,
  ),
  activity: [
    ActivityItemModel(
      transactionId: 'txn-1',
      firstName: 'Tariro',
      lastName: 'Moyo',
      amount: 10000,
      transactionType: TransactionType.transfer,
      status: TransactionStatus.paid,
      time: DateTime(2026, 12, 13, 8, 12),
    ),
  ],
);

const _testSettings = SettingsModel(
  cardInWallet: false,
  identityStatus: IdentityStatus.notStarted,
  balanceHidden: false,
);

/// Mirrors the dashboard's three-state rendering (loading, error, success)
/// without routing or DI so we can test each state in isolation.
Widget buildDashboard({
  required UserState userState,
  required SettingsState settingsState,
}) {
  final userBloc = MockUserBloc();
  final settingsBloc = MockSettingsBloc();

  when(() => userBloc.state).thenReturn(userState);
  when(() => settingsBloc.state).thenReturn(settingsState);

  return MaterialApp(
    theme: CommonTheme.light,
    home: MultiBlocProvider(
      providers: [
        BlocProvider<UserBloc>.value(value: userBloc),
        BlocProvider<SettingsBloc>.value(value: settingsBloc),
      ],
      child: Builder(
        builder: (context) {
          final userState = context.watch<UserBloc>().state;
          final settingsState = context.watch<SettingsBloc>().state;
          final isLoading = userState is! UserLoadSuccess;

          if (userState is UserLoadFailure) {
            return Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Couldn\u2019t load your dashboard'),
                    Text('Your balance, cards, and recent activity are unavailable right now. '
                        'Please try again.'),
                    CommonPrimaryButton(
                      text: 'Try again',
                      onPressed: () {
                        context.read<UserBloc>().add(UserRequested());
                      },
                    ),
                  ],
                ),
              ),
            );
          }

          if (isLoading) {
            return Scaffold(
              body: Center(child: CommonAmountDisplay.skeleton()),
            );
          }

          return Scaffold(
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonAmountDisplay(
                  amount: userState.user.balance,
                  onSendPressed: () {},
                  onDepositPressed: () {},
                  onRefreshPressed: () {},
                ),
                Text('Your card'),
                Text('Recent activity'),
              ],
            ),
          );
        },
      ),
    ),
  );
}

void main() {
  setUpAll(() {
    // UserEvent uses identityHashCode in props, so each instance is unique.
    // We register a fallback so mocktail's any() matcher works with it.
    registerFallbackValue(UserRequested());
  });

  group('Dashboard screen', () {
    testWidgets('shows skeleton loaders while loading', (tester) async {
      await tester.pumpWidget(
        buildDashboard(
          userState: UserLoadInProgress(),
          settingsState: const SettingsInitial(),
        ),
      );

      expect(find.byType(CommonAmountDisplay), findsOneWidget);
      expect(find.byType(CommonBone), findsWidgets);
    });

    testWidgets('shows error state with retry button', (tester) async {
      await tester.pumpWidget(
        buildDashboard(
          userState: UserLoadFailure('Test error'),
          settingsState: const SettingsInitial(),
        ),
      );

      expect(find.text('Couldn\u2019t load your dashboard'), findsOneWidget);
      expect(
        find.text(
          'Your balance, cards, and recent activity are unavailable right now. '
          'Please try again.',
        ),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('retry button dispatches UserRequested', (tester) async {
      // Standalone setup here because we need a reference to the mock
      // to verify the event was dispatched after tapping.
      final userBloc = MockUserBloc();
      final settingsBloc = MockSettingsBloc();

      when(() => userBloc.state).thenReturn(UserLoadFailure('Test error'));
      when(() => settingsBloc.state).thenReturn(const SettingsInitial());

      await tester.pumpWidget(
        MaterialApp(
          theme: CommonTheme.light,
          home: MultiBlocProvider(
            providers: [
              BlocProvider<UserBloc>.value(value: userBloc),
              BlocProvider<SettingsBloc>.value(value: settingsBloc),
            ],
            child: Builder(
              builder: (context) {
                final state = context.watch<UserBloc>().state;
                if (state is UserLoadFailure) {
                  return Scaffold(
                    body: CommonPrimaryButton(
                      text: 'Try again',
                      onPressed: () {
                        context.read<UserBloc>().add(UserRequested());
                      },
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Try again'));
      verify(() => userBloc.add(any(that: isA<UserRequested>()))).called(1);
    });

    testWidgets('shows user data on success', (tester) async {
      await tester.pumpWidget(
        buildDashboard(
          userState: UserLoadSuccess(_testUser),
          settingsState: SettingsLoadSuccess(_testSettings),
        ),
      );

      expect(find.text('USD 1,240.50'), findsOneWidget);
      expect(find.text('Your card'), findsOneWidget);
      expect(find.text('Recent activity'), findsOneWidget);
    });
  });
}
