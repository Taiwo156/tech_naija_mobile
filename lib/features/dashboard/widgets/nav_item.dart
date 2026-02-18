import 'package:flutter/material.dart';
import '../../../themes/app_colours.dart';

class NavItem extends BottomNavigationBarItem {
  NavItem({
    required IconData inactiveIcon,
    required IconData activeIcon,
    required String label,
    required bool isSelected,
  }) : super(
          icon: isSelected
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 24,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColours.navBarSelected,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Icon(activeIcon),
                  ],
                )
              : Icon(inactiveIcon),
          label: label,
        );
}