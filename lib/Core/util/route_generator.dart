import 'package:carrentalsystem/Core/util/route_const.dart';
import 'package:carrentalsystem/add_car_form.dart';
import 'package:carrentalsystem/botton_navbar.dart';
import 'package:carrentalsystem/homePage.dart';
import 'package:carrentalsystem/letStart.dart';
import 'package:carrentalsystem/loginpage.dart';
import 'package:carrentalsystem/model/car.dart';
import 'package:carrentalsystem/registerPage.dart';
import 'package:carrentalsystem/view_car_list_screen.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static navigateToPage(BuildContext context, String route,
      {dynamic arguments}) {
    Navigator.push(context,
        generateRoute(RouteSettings(name: route, arguments: arguments)));
  }

  static navigateToPageWithoutStack(BuildContext context, String route,
      {dynamic arguments}) {
    Navigator.pushAndRemoveUntil(
        context,
        generateRoute(RouteSettings(name: route, arguments: arguments)),
        (route) => false);
  }

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_) => const Login());
      case Routes.signupRoute:
        return MaterialPageRoute(builder: (_) => const Signup());
      // case Routes.roleSelectionRoute:
      //   return MaterialPageRoute(builder: (_) => const RoleSelection());
      case Routes.getStartedRoute:
        return MaterialPageRoute(builder: (_) => const GetStarted());
      case Routes.buttomNavbarRoute:
        return MaterialPageRoute(builder: (_) => const BottomNavbar1());
      case Routes.homeRoute:
        return MaterialPageRoute(builder: (_) => const Home());
      case Routes.addCarDetailsRoute:
        return MaterialPageRoute(
            builder: (_) => AddCarForm(
                  car: settings.arguments as Car,
                ));
      case Routes.viewCarListRoute:
        return MaterialPageRoute(builder: (_) => const ViewCarListScreen());

      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                      child: Text('No route defined for ${settings.name}')),
                ));
    }
  }
}
