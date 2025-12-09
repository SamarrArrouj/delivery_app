import 'package:delivery_app/components/my_drawer_tile.dart';
import 'package:delivery_app/pages/login_page.dart';
import 'package:delivery_app/pages/settings_page.dart';
import 'package:delivery_app/services/auth/auth_service.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  void logout() {
    final authService = AuthService();
    authService.signOut();
      }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        children: [
         
          Padding(
            padding: const EdgeInsets.only(top: 100.0),
            child: Icon(
              Icons.lock_open_rounded,
              size: 80,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Divider(
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),

        
          MyDrawerTile(
            text: "H O M E",
            icon: Icons.home,
            onTap: () => Navigator.pop(context),
          ),

         
          MyDrawerTile(
            text: "S E T T I N G S",
            icon: Icons.settings,
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsPage(),
              ),
            );
            },
          ),

          const Spacer(),

       
         MyDrawerTile(
  text: "L O G O U T",
  icon: Icons.logout,
  onTap: () async {
    final authService = AuthService();
    await authService.signOut();

    // Redirection vers la page de login et suppression de la pile
  Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (context) => const LoginPage()),
  (route) => false,
);
  },
),


          const SizedBox(height: 25),
        ],
      ),
    );
  }
}
