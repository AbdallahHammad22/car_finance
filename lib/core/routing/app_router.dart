import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/splash/screens/splash_screen.dart';
import '../../features/home/screens/main_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/purchase/screens/purchase_screen.dart';
import '../../data/models/car_model.dart';
import '../logic/main_provider.dart';
import 'routes.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case Routes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case Routes.home:
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (_) => MainProvider(),
            child: const MainScreen(),
          ),
        );
      case Routes.purchase:
        final car = settings.arguments as CarModel;
        return MaterialPageRoute(builder: (_) => PurchaseScreen(car: car));
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
