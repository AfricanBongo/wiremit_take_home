import 'package:auto_route/auto_route.dart';
import 'package:common_ui/common_ui.dart';
import 'package:common_ui/components/chips/common_status_chip.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wiremit_take_home/dependency_injection.dart';
import 'package:wiremit_take_home/features/debit_card/bloc/show_details_cubit.dart';

import '../../dashboard/model/user_model.dart';

@RoutePage()
class CardDetailsScreen extends StatefulWidget implements AutoRouteWrapper {
  final UserModel user;

  const CardDetailsScreen({super.key, required this.user});

  @override
  State<CardDetailsScreen> createState() => _CardDetailsScreenState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(create: (_) => getIt<ShowDetailsCubit>(), child: this);
  }
}

class _CardDetailsScreenState extends State<CardDetailsScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    context.read<ShowDetailsCubit>().onAppLifecycleStateChanged(state);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar(title: 'Your card'),
      body: SafeArea(
        maintainBottomViewPadding: true,
        child: Padding(
          padding: EdgeInsets.all(CommonDimens.pScreen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocConsumer<ShowDetailsCubit, ShowDetailsState>(
                listener: (context, state) {
                  final message = switch (state) {
                    ShowDetailsHidden() => 'Card details have been hidden',
                    ShowDetailsVisible() =>
                      'Card details are visible for the next 30 seconds',
                    ShowDetailsRejected() =>
                      'Sorry, we couldn\'t verify you, sensitive card details cannot be shown at this time',
                    ShowDetailsFailed() => state.message,
                    ShowDetailsInProgress() => '',
                  };

                  if (state is! ShowDetailsInProgress) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: context.theme.colors.primarySoft,
                        content: Text(
                          message,
                          style: context.theme.textStyles.body2.copyWith(
                            color: context.theme.colors.textPrimary,
                          ),
                        ),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  final card = widget.user.card;
                  final showDetails = state is ShowDetailsVisible;
                  return CommonDebitCardFull(
                    cardholderName: widget.user.fullName,
                    cardNumber: showDetails
                        ? card.fullNumberFormatted
                        : card.maskedNumber,
                    expiry: card.formattedExpiry,
                    cvv: showDetails ? card.cvv : null,
                  );
                },
              ),

              SizedBox(height: CommonDimens.s6),

              Align(
                alignment: Alignment.center,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 300),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonDebitCardAction(
                        label: 'Freeze',
                        icon: CommonIcons.snowflake,
                        onActionPressed: () {},
                      ),
                      BlocBuilder<ShowDetailsCubit, ShowDetailsState>(
                        builder: (context, state) {
                          final enabled =
                              state is ShowDetailsHidden ||
                              state is ShowDetailsFailed;
                          return CommonDebitCardAction(
                            label: 'Show details',
                            icon: CommonIcons.creditCard,
                            onActionPressed: enabled
                                ? () async {
                                    await context
                                        .read<ShowDetailsCubit>()
                                        .onMakeVisible();
                                  }
                                : null,
                          );
                        },
                      ),
                      CommonDebitCardAction(
                        label: 'Limits',
                        icon: CommonIcons.slidersHorizontal,
                        onActionPressed: () {},
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: CommonDimens.s8),

              Align(alignment: Alignment.center, child: CommonWalletButton()),

              SizedBox(height: CommonDimens.s10),
              Text(
                'CARD',
                style: context.theme.textStyles.heading.copyWith(
                  color: context.theme.colors.textSecondary,
                ),
              ),

              SizedBox(height: CommonDimens.s4),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Status', style: context.theme.textStyles.body1),
                  CommonStatusChip(
                    label: 'Active',
                    status: CommonChipStatus.success,
                    size: CommonChipSize.regular,
                  ),
                ],
              ),
              SizedBox(height: CommonDimens.s2),

              CommonSwitch(label: 'Contactless payments', initialState: true),

              CommonSwitch(label: 'Online payments', initialState: true),
            ],
          ),
        ),
      ),
    );
  }
}
