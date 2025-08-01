import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../components/drawer.dart';
import '../screens/home.dart';

final GoRouter router = GoRouter(
  initialLocation: "/home",
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        final String? routeName = getRouteName(state);

        return Scaffold(
          drawer: AppDrawer(),
          body: child,
          appBar: AppBar(
            backgroundColor: Theme
                .of(context)
                .colorScheme
                .surface,
            title: Text(routeName ?? "Flutter Calculator"),
            actions: [IconButton(onPressed: () {}, icon: Icon(Icons.history))],
          ),
        );
      },
      routes: [
        GoRoute(
          path: "/home",
          name: "Flutter Calculator",
          builder: (context, state) {
            return HomePage();
          },
        ),

        GoRoute(
          path: "/details/:id",
          name: "Details",
          builder: (context, state) {
            final String id = state.pathParameters['id'] ?? '0';
            return Scaffold(
              body: Center(child: Text('Details for item $id', style: Theme
                  .of(context)
                  .textTheme
                  .headlineMedium)),
            );
          },
        ),
      ],
    ),
  ],
);

String? getRouteName(GoRouterState state) {
  return state.name;
}

