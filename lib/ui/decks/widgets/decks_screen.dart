import 'package:flutter/material.dart';
import 'package:magic/ui/core/ui/magic_dialog.dart';
import 'package:magic/ui/deck_build/widgets/deck_build_screen.dart';
import 'package:magic/ui/deck_view/view_models/deck_view_view_model.dart';
import 'package:magic/ui/deck_view/widgets/deck_view_screen.dart';
import 'package:magic/ui/decks/view_models/decks_view_model.dart';
import 'package:magic/ui/decks/widgets/deck_widget.dart';
import 'package:magic/utils/stack_navigator.dart';
import 'package:provider/provider.dart';

class DecksScreen extends StatefulWidget {
  final DecksViewModel viewModel;

  const DecksScreen({super.key, required this.viewModel});

  @override
  State<DecksScreen> createState() => _DecksScreenState();
}

class _DecksScreenState extends State<DecksScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Decks')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          push(DeckBuildScreen(viewModel: context.read()));
        },
      ),
      body: Consumer<DecksViewModel>(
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
                ],
              ),
            );
          }

          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.decks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.style_outlined,
                    size: 64,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No decks yet',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Create your first deck to get started',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: viewModel.decks.length,
              itemBuilder: (context, index) {
                final deck = viewModel.decks[index];
                return DeckWidget(
                  deck: deck,
                  onTap: () {
                    push(DeckViewScreen(viewModel: DeckViewViewModel(deck)));
                  },
                  onEdit: () {
                    push(
                      DeckBuildScreen(
                        viewModel: context.read(),
                        editingDeck: deck,
                      ),
                    );
                  },
                  onDelete: () => _deleteDeck(deck.id, deck.name),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Future<void> _deleteDeck(String deckId, String deckName) async {
    final confirmed = await MagicDialog.showConfirmation(
      context: context,
      title: 'Delete Deck',
      message:
          'Are you sure you want to delete "$deckName"? This action cannot be undone.',
      confirmLabel: 'Delete',
      cancelLabel: 'Cancel',
      icon: Icons.delete_outline,
      isDestructive: true,
    );

    if (!confirmed) return;
    if (!mounted) return;

    final viewModel = widget.viewModel;
    MagicDialog.showLoading(context: context, title: 'Deleting deck...');

    final success = await viewModel.deleteDeck(deckId);

    if (!mounted) return;
    Navigator.of(context).pop(); // Close loading dialog

    if (success) {
      MagicDialog.showSuccess(
        context: context,
        title: 'Deck deleted',
        message: 'The deck has been deleted successfully.',
      );
    } else {
      MagicDialog.showError(
        context: context,
        title: 'Error deleting deck',
        message: viewModel.errorMessage ?? 'Unknown error',
      );
    }
  }
}
