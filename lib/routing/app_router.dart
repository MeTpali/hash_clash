import 'package:auto_route/auto_route.dart';

import '../presentation/auth/pages/auth_screen.dart';
import '../presentation/auth/pages/login_screen.dart';
import '../presentation/auth/pages/registration_screen.dart';
import '../presentation/home/pages/home_page.dart';
import '../presentation/home/pages/text_page.dart';
import '../presentation/profile/pages/profile_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: AuthRoute.page, initial: true),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: RegistrationRoute.page),
    AutoRoute(page: HomeRoute.page),
    AutoRoute(page: ProfileRoute.page),
    AutoRoute(page: TextRoute.page),
  ];
}
