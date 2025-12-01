import 'package:flutter/material.dart';
import 'package:magic/domain/model/user.dart';
import 'package:magic/ui/core/ui/user_image.dart';
import 'package:magic/ui/help/widgets/help_screen.dart';
import 'package:magic/ui/user_edit/widgets/user_edit_screen.dart';
import 'package:magic/utils/stack_navigator.dart';
import 'package:magic/ui/core/view_model/drawer_view_model.dart';
import 'package:provider/provider.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<DrawerViewModel>();
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(User().displayName!),
                UserImage(imagePath: User().photoUrl, size: 100),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text("Edit User Data"),
            subtitle: const Text("name, login, password ..."),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () async {
              // Close side menu
              pop();

              push(const UserEditScreen());
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text("Help"),
            subtitle: const Text("how to use"),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              // Close side menu
              pop();

              push(const HelpScreen());
            },
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text("Logout"),
            subtitle: const Text("Logout"),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              pop();

              viewModel.logout();
            },
          ),
        ],
      ),
    );
  }
}
