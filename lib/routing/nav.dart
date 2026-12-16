import 'package:auto_route/auto_route.dart';
import 'nav.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    CupertinoRoute(page: DashboardRoute.page, initial: true),
    CupertinoRoute(page: CardDetailsRoute.page),
    CupertinoRoute(page: AddToWalletRoute.page, fullscreenDialog: true),
    CupertinoRoute(page: VerifyDocumentRoute.page),
    CupertinoRoute(page: LivenessCheckRoute.page),
    CupertinoRoute(page: ReviewSubmitRoute.page),
    CupertinoRoute(page: ComponentGalleryRoute.page),
  ];
}
