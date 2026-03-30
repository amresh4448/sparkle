import 'package:get/get.dart';
import 'package:sparkle/features/auth/binding/auth_binding.dart';
import 'package:sparkle/features/auth/presentation/screens/login_view.dart';
import 'package:sparkle/features/auth/presentation/screens/signup_view.dart';
import 'package:sparkle/features/dashbord/bindings/dashboard_binding.dart';
import 'package:sparkle/features/dashbord/presentation/screens/dashboard_screen.dart';
import 'package:sparkle/features/insights/presentation/insights.dart';
import 'package:sparkle/features/profile/bindings/profile_binding.dart';
import 'package:sparkle/features/profile/presentation/profile.dart';
import 'package:sparkle/features/profile/presentation/screens/add_dependent_screen.dart';
import 'package:sparkle/features/records/presentation/screens/add_records.dart';
import 'package:sparkle/features/records/presentation/screens/records.dart';
import 'package:sparkle/routes/app_routes.dart';
import 'package:sparkle/routes/auth_middleware.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.login,
      page: () => LoginView(),
      binding: RecordBinding(),
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: Routes.signup,
      page: () => SignupView(),
      binding: RecordBinding(),
    ),

    GetPage(
      name: Routes.dashboard,
      page: () => DashboardScreen(),
      binding: DashboardBinding(),
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: Routes.records,
      page: () => Records(),
      binding: DashboardBinding(),
    ),

    GetPage(
      name: Routes.insights,
      page: () => Insights(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.profile,
      page: () => Profile(),
      binding: DashboardBinding(),
    ),

    GetPage(
      name: Routes.addRecord,
      page: () => AddRecord(),
      binding: RecordBinding(),
    ),
    GetPage(
      name: Routes.addDependent,
      page: () => AddDependentScreen(),
      binding: ProfileBinding(),
    ),
  ];
}
