
import 'package:flutter/material.dart';

import 'drawer_header_widget.dart';
import 'drawer_menu_items.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeaderWidget(),
          DrawerMenuItems(),
        ],
      ),
    );
  }
}