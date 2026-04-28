import 'package:badges/badges.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NotificationBox extends StatelessWidget {
  const NotificationBox({super.key, this.number = 0, this.onTap});

  final int number;
  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.grey.withValues(alpha: .3),
          ),
        ),
        child: number > 0 ? _buildNofiedIcon(number) : _buildIcon(),
      ),
    );
  }

  _buildNofiedIcon(int number) {
    return Badge(
      position: BadgePosition.topEnd(top: -7, end: 2),
      badgeContent: Text(
        number > 0 ? number.toString() : '0',
        style: TextStyle(color: Colors.white),
      ),
      child: _buildIcon(),
    );
  }

  _buildIcon() {
    return Icon(
      FontAwesomeIcons.solidBell,
      size: 20,
    );
  }
}
