import 'package:flutter/material.dart';
import 'package:magic/ui/user_edit/view_model/user_edit_view_model.dart';
import 'package:provider/provider.dart';

class UserEditScreen extends StatelessWidget {
  const UserEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserEditViewModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Edit User')),
        body: Consumer<UserEditViewModel>(
          builder: (context, viewModel, child) {
            return const Center(child: Text('User Edit Screen'));
          },
        ),
      ),
    );
  }
}
