import 'package:flutter/material.dart';
import 'package:magic/domain/model/user.dart';
import 'package:magic/ui/user_edit/view_model/user_edit_view_model.dart';
import 'package:provider/provider.dart';

class UserEditScreen extends StatefulWidget {
  const UserEditScreen({super.key});

  @override
  State<UserEditScreen> createState() => _UserEditScreenState();
}

class _UserEditScreenState extends State<UserEditScreen> {
  final user = User(
    id: 'lkdafjsdçl',
    email: 'email@gmail.com',
    password: 'senha',
    displayName: 'Fulano mocado',
  );
  final userDisplayName = TextEditingController();

  bool displayNameEditable = false;

  @override
  void initState() {
    super.initState();
    userDisplayName.text = user.displayName!;
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserEditViewModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Edit User')),
        body: Consumer<UserEditViewModel>(
          builder: (context, viewModel, child) {
            return Container(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: userDisplayName,
                          readOnly: !displayNameEditable,
                          onFieldSubmitted: (_) {
                            setState(() {
                              displayNameEditable = false;
                            });
                          },
                        ),
                      ),
                      !displayNameEditable
                          ? ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  displayNameEditable = true;
                                });
                              },
                              child: Icon(Icons.edit),
                            )
                          : TextButton(
                              onPressed: () {},
                              child: Icon(Icons.edit),
                            ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
