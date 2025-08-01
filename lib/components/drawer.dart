import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.inversePrimary,),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              verticalDirection: VerticalDirection.down,
              children: [
                Text('Calculator Menu', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white))
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              context.go("/home");
            },
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('History'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              context.go("/details/3");
            },
          ),
          ExpansionTile(
            leading: const Icon(Icons.star),
            title: const Text("Advanced"),
            children: [
              ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                leading: const Icon(Icons.calculate),
                title: const Text('Scientific Calculator'),
                onTap: () {
                  // Navigate to scientific calculator page
                },
              ),
              ListTile(
                leading: const Icon(Icons.calculate),
                title: const Text('Scientific Calculator'),
                onTap: () {
                  // Navigate to scientific calculator page
                },
              ),
              ListTile(
                leading: const Icon(Icons.calculate),
                title: const Text('Scientific Calculator'),
                onTap: () {
                  // Navigate to scientific calculator page
                },
              ),
              ListTile(
                leading: const Icon(Icons.calculate),
                title: const Text('Scientific Calculator'),
                onTap: () {
                  // Navigate to scientific calculator page
                },
              ),
            ],
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              // Navigate to settings page
            },
          ),
        ],
      ),
    );
  }
}
