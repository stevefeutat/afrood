import 'package:flutter/material.dart';

class ProfileMenuWidget extends StatelessWidget {
  final String title;
  final bool endIcon;
  final IconData icon;
  final void Function()? onTap;
  final Color? textColor;
  const ProfileMenuWidget(
      {super.key,
      required this.title,
      this.endIcon = true,
      required this.icon,
      required this.onTap,
      this.textColor});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,selectedColor: Theme.of(context).colorScheme.secondary,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100), color: Theme.of(context).colorScheme.onTertiary),
        child: Icon(
          icon,
          color: Colors.white,
        ),
      ),
      title: Text(title,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                    )),
      trailing: endIcon
          ? Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: Theme.of(context).colorScheme.onTertiary),
              child: const Icon(
                Icons.arrow_forward,
                color: Colors.white,
              ),
            )
          : null,
    );
  }
}
