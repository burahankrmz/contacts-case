import 'package:contacts/features/contacts/presentation/contacts_screen/contacts_screen.dart';
import 'package:contacts/routing/route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();
  const AppRouter._();

  static AppRouter get instance => const AppRouter._();
  GoRouter goRouter() {
    return GoRouter(
      navigatorKey: navigatorKey,
      routes: [
        GoRoute(
          path: '/',
          name: RouteNames.contacts,
          builder: (context, state) => const ContactsScreen(),
        ),
      ],
    );
  }
}
