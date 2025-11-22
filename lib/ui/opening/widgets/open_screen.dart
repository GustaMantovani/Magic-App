import 'package:flutter/material.dart';
import 'package:magic/ui/opening/view_model/open_view_model.dart';
import 'package:provider/provider.dart';

class OpenScreen extends StatefulWidget {
  const OpenScreen({super.key});

  @override
  State<OpenScreen> createState() => _OpenScreenState();
}

class _OpenScreenState extends State<OpenScreen> {
  @override
  void initState() {
    super.initState();
    context.read<OpenViewModel>().listenAuthChanges(context);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
