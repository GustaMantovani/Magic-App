import 'package:flutter/material.dart';
import 'package:magic/ui/help/view_model/help_view_model.dart';
import 'package:provider/provider.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HelpViewModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Help')),
        body: Consumer<HelpViewModel>(
          builder: (context, viewModel, child) {
            return const Center(child: Text('Help Screen'));
          },
        ),
      ),
    );
  }
}
