import 'package:flutter/material.dart';
import 'package:magic/ui/cards/view_model/cards_view_model.dart';
import 'package:magic/ui/core/ui/card_widget.dart';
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
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Theme.of(context).colorScheme.error,
                ),
                const SizedBox(height: 16),
                Text(
                  'Error: ${viewModel.errorMessage}',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => viewModel.load(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (viewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (viewModel.cards.isEmpty) {
          return const Center(child: Text('No cards found'));
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: viewModel.cards.length,
            itemBuilder: (context, index) {
              final card = viewModel.cards[index];
              return MagicCardWidget(
                card: card,
                onTap: () {
                  // TODO: Navigate to card detail screen
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Tapped on ${card.name}'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
