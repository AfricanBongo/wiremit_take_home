import 'package:auto_route/auto_route.dart';
import 'package:common_ui/common_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wiremit_take_home/features/dashboard/bloc/settings_bloc.dart';
import 'package:wiremit_take_home/features/dashboard/bloc/user_bloc.dart';
import 'package:wiremit_take_home/routing/nav.gr.dart';
import 'package:wiremit_take_home/utils/presentation/presentation_mappers.dart';

import '../../../dependency_injection.dart';
import '../model/settings_model.dart';

@RoutePage()
class DashboardScreen extends StatelessWidget implements AutoRouteWrapper {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userState = context.watch<UserBloc>().state;
    final settingsState = context.watch<SettingsBloc>().state;
    final isLoading = userState is! UserLoadSuccess;

    if (userState is UserLoadFailure) {
      return Scaffold(
        bottomNavigationBar: CommonNavBar(
          onTap: (index) {
            if (index == 3) context.router.push(const ComponentGalleryRoute());
          },
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 360),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/illustrations/dashboard-failure.svg',
                    height: 180,
                    width: 180,
                  ),
                  SizedBox(height: CommonDimens.s6),
                  Text(
                    'Couldn’t load your dashboard',
                    style: context.theme.textStyles.title.copyWith(
                      color: context.theme.colors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: CommonDimens.s2),
                  Text(
                    'Your balance, cards, and recent activity are unavailable right now. '
                    'Please try again.',
                    style: context.theme.textStyles.body1.copyWith(
                      color: context.theme.colors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: CommonDimens.s6),
                  CommonPrimaryButton(
                    text: 'Try again',
                    onPressed: () {
                      context.read<UserBloc>().add(UserRequested());
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: isLoading
          ? CommonHomeAppBar.skeleton(parentContext: context)
          : CommonHomeAppBar(
              parentContext: context,
              firstName: userState.user.firstName,
              profileImageProvider: const AssetImage(
                'assets/images/profile_picture.png',
              ),
              onDebugPressed: () {
                // Simulate data refresh and then force the failure
                context.read<UserBloc>().add(UserFailureForced());
              },
            ),
      bottomNavigationBar: CommonNavBar(
        onTap: (index) {
          if (index == 3) context.router.push(const ComponentGalleryRoute());
        },
      ),
      body: SafeArea(
        maintainBottomViewPadding: true,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  CommonDimens.pScreen, CommonDimens.pScreen, CommonDimens.pScreen, CommonDimens.s0
                ),
                child: Column(
                  children: [
                    CommonSkeleton(
                      enabled: isLoading,
                      child: isLoading
                          ? CommonAmountDisplay.skeleton()
                          : CommonAmountDisplay(
                              amount: userState.user.balance,
                              onSendPressed: () {},
                              onDepositPressed: () {},
                              onRefreshPressed: () {},
                            ),
                    ),

                    SizedBox(height: CommonDimens.s6),

                    if (!isLoading)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Your card',
                            style: context.theme.textStyles.heading,
                          ),
                          CommonPlainButton(
                            text: 'Manage',
                            onPressed: () {
                              context.router.push(
                                CardDetailsRoute(user: userState.user),
                              );
                            },
                          ),
                        ],
                      )
                    else
                      SizedBox(height: CommonDimens.s10),

                    CommonSkeleton(
                      enabled: isLoading,
                      child: isLoading
                          ? CommonDebitCardMini.skeleton()
                          : CommonDebitCardMini(
                              title:
                                  'Wiremit ${StringFormatter.capitalize(userState.user.card.type.name)}',
                              subtitle: '•••• ${userState.user.card.last4}',
                              cardInWallet: settingsState is SettingsLoadSuccess
                                  ? settingsState.settings.cardInWallet
                                  : false,
                              onVerifyPressed:
                                  settingsState is SettingsLoadSuccess
                                  ? settingsState.settings.identityStatus !=
                                            IdentityStatus.verified
                                        ? () {
                                            context.router.push(
                                              const VerifyDocumentRoute(),
                                            );
                                          }
                                        : null
                                  : null,
                            ),
                    ),

                    SizedBox(height: CommonDimens.s6),

                    if (!isLoading)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Recent activity',
                            style: context.theme.textStyles.heading,
                          ),
                          CommonPlainButton(text: 'See all', onPressed: () {}),
                        ],
                      )
                    else
                      SizedBox(height: CommonDimens.s10),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: CommonDimens.pScreen),
              sliver: SliverList.builder(
                itemCount: isLoading ? 4 : userState.user.activity.length,
                itemBuilder: (context, index) {
                  if (isLoading) {
                    return CommonSkeleton(
                      enabled: true,
                      child: CommonActivityListTile.skeleton(),
                    );
                  }
                  final item = userState.user.activity[index];
                  return CommonActivityListTile(
                    fullName: '${item.firstName} ${item.lastName}',
                    amount: item.amount,
                    activityType: item.transactionType.toActivityType(),
                    activityStatus: item.status.toActivityStatus(),
                    timestamp: item.time,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<UserBloc>()..add(UserRequested()),
      child: this,
    );
  }
}
