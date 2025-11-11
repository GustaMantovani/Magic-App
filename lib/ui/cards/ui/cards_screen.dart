import 'package:flutter/material.dart';
import 'package:magic/ui/cards/view_model/cards_view_model.dart';
import 'package:provider/provider.dart';

class CardsScreen extends StatefulWidget {
  final CardsViewModel viewModel;

  const CardsScreen({super.key, required this.viewModel});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.load();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CardsViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.errorMessage != null) {
          return Text('Error: ${viewModel.errorMessage}');
        }

        if (viewModel.isLoading) {
          return CircularProgressIndicator();
        }

        return Text('Result: ${viewModel.cards}');
      },
    );
  }
}
