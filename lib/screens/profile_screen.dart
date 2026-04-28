
import 'package:afrood/components/custom_button.dart';
import 'package:afrood/components/profile_menu_widget.dart';
import 'package:afrood/models/user.dart';
import 'package:afrood/screens/settings_screen.dart';
import 'package:afrood/screens/update_profile_screen.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final User user;
  const ProfileScreen({super.key, required this.user});
  //final user=FirebaseAuth.instance.currentUser!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          padding: EdgeInsets.all(5),
          child: Container(
            height: 8.0,
            width: 8.0,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                    image: AssetImage('lib/assets/pics/logo-color.png'),
                    fit: BoxFit.fill)),
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(
          'Profile',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        centerTitle: true,
      ),
      backgroundColor: Theme.of(context).colorScheme.tertiary,
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 25.0,
          ),
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 5.0),
                SizedBox(
                  height: 120,
                  width: 120,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.asset(user.imagePath, fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(height: 5.0),
                Text(
                  user.name,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.mail_outline_rounded),
                    Text(
                      user.email,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 5.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.phone_outlined),
                    Text(
                      user.phone,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                CustomButton(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) {
                          return UpdateProfileScreen(user: user);
                        }),
                      );
                    },
                    text: 'Edit Profile'),
                const SizedBox(height: 10.0),
                Divider(
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 10.0),
                ProfileMenuWidget(
                    textColor: Theme.of(context).colorScheme.primary,
                    icon: Icons.settings,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) {
                          return SettingsScreen(
                            title: 'Settings',
                          );
                        }),
                      );
                    },
                    title: 'Settings'),
                ProfileMenuWidget(
                    textColor: Theme.of(context).colorScheme.primary,
                    icon: Icons.info_outline,
                    onTap: () {},
                    title: 'About'),
                Divider(
                  color: Theme.of(context).colorScheme.primary,
                ),
                ProfileMenuWidget(
                  textColor: Theme.of(context).colorScheme.primary,
                  icon: Icons.logout,
                  onTap: () {},
                  title: 'Log out',
                  endIcon: false,
                ),
                ProfileMenuWidget(
                    textColor: Theme.of(context).colorScheme.primary,
                    icon: Icons.delete_forever,
                    onTap: () {
                      //FirebaseAuth.instance.signOut();
                    },
                    title: 'Delete Account',
                    endIcon: false),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
