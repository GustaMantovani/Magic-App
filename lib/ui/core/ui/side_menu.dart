import 'package:flutter/material.dart';
import 'package:magic/data/services/firestores_storage_service.dart';
import 'package:magic/domain/model/user.dart';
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
          const DrawerHeader(
            decoration: BoxDecoration(),
            child: Text('Drawer Header'),
          ),
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text("Edit User Data"),
            subtitle: const Text("name, login, password ..."),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () async {
              // Close side menu
              pop();

              push(UserEditScreen());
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
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text("Firestore"),
            subtitle: const Text("Logout"),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () async {
              print("vish");
              User user = User(
                id: '2222',
                email: 'teste@gmail.com',
                password: 'senha',
                displayName: 'Fulano',
              );
              await FirestoresStorageService().saveUser(user);
            },
          ),
        ],
      ),
    );
  }
}
