import 'package:flutter/material.dart' hide Card;
import 'package:magic/domain/model/card.dart';
import 'package:magic/domain/model/deck.dart';
import 'package:magic/ui/core/themes/app_theme.dart';
import 'package:magic/ui/core/ui/card_details.dart';
import 'package:magic/ui/core/ui/magic_dialog.dart';
import 'package:magic/ui/deck_build/view_model/deck_build_view_model.dart';
import 'package:magic/utils/stack_navigator.dart';
import 'package:provider/provider.dart';

class DeckBuildScreen extends StatefulWidget {
  final DeckBuildViewModel viewModel;

  DeckBuildScreen({super.key, required this.viewModel, Deck? editingDeck}) {
    if (editingDeck != null) viewModel.enterEditMode(editingDeck);
  }

  @override
  State<DeckBuildScreen> createState() => _DeckBuildScreenState();
}

class _DeckBuildScreenState extends State<DeckBuildScreen> {
  final _searchController = TextEditingController();
  final _deckNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _deckNameController.text = widget.viewModel.deckName;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _deckNameController.dispose();
    if (widget.viewModel.isEditing()) widget.viewModel.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DeckBuildViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Build Deck'),
            actions: [
              IconButton(
                icon: const Icon(Icons.save),
                onPressed: viewModel.canSave ? () => _saveDeck() : null,
              ),
            ],
          ),
          body: Column(
            children: [
              // Deck name input
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _deckNameController,
                  decoration: InputDecoration(
                    labelText: 'Deck Name',
                    hintText: 'Enter deck name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.style),
                  ),
                  onChanged: (value) => viewModel.setDeckName(value),
                ),
              ),

              // Deck stats
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    _buildStatChip(
                      context,
                      Icons.layers,
                      '${viewModel.totalCards} cards',
                    ),
                    const SizedBox(width: 12),
                    _buildStatChip(
                      context,
                      Icons.auto_awesome,
                      '${viewModel.uniqueCards} unique',
                    ),
                    const Spacer(),
                    if (viewModel.deckCards.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.list),
                        onPressed: () => _showDeckList(),
                      ),
                  ],
                ),
              ),

              // Validation status
              if (viewModel.deckCards.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: _buildValidationStatus(viewModel),
                ),

              const SizedBox(height: 8),

              // Search bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search cards to add...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              viewModel.searchCards('');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onSubmitted: (value) => viewModel.searchCards(value),
                  onChanged: (value) => setState(() {}),
                ),
              ),

              const SizedBox(height: 16),

              // Available cards grid
              Expanded(child: _buildContent(viewModel)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatChip(BuildContext context, IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.magicColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.magicColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppTheme.magicColor),
          const SizedBox(width: 6),
          Text(
            text,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.magicColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildValidationStatus(DeckBuildViewModel viewModel) {
    final validation = viewModel.currentDeck.validation;
    final isValid = validation.valid;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: (isValid ? Colors.green : Colors.orange).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: (isValid ? Colors.green : Colors.orange).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.warning,
            color: isValid ? Colors.green : Colors.orange,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              isValid ? 'Deck is valid!' : validation.details ?? 'Invalid deck',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isValid ? Colors.green : Colors.orange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(DeckBuildViewModel viewModel) {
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

    if (viewModel.availableCards.isEmpty && viewModel.searchQuery == '') {
      return const Center(child: Text('Search for cards'));
    }

    if (viewModel.availableCards.isEmpty && viewModel.searchQuery == '') {
      return const Center(child: Text('Search for cards'));
    }

    if (viewModel.availableCards.isEmpty) {
      return const Center(child: Text('No cards found'));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: viewModel.availableCards.length,
        itemBuilder: (context, index) {
          final card = viewModel.availableCards[index];
          final quantity = viewModel.getCardQuantity(card);

          return Stack(
            children: [
              GestureDetector(
                onTap: () => push(CardDetails(card: card)),
                child: AbsorbPointer(
                  child: Opacity(
                    opacity: quantity > 0 ? 0.7 : 1.0,
                    child: _buildCardWidget(card),
                  ),
                ),
              ),
              // Add/Remove buttons
              Positioned(
                bottom: 8,
                right: 8,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (quantity > 0)
                      FloatingActionButton.small(
                        heroTag: 'remove_${card.id}',
                        onPressed: () => viewModel.removeCard(card),
                        backgroundColor: Colors.red,
                        child: const Icon(Icons.remove, size: 16),
                      ),
                    if (quantity > 0) const SizedBox(width: 4),
                    FloatingActionButton.small(
                      heroTag: 'add_${card.id}',
                      onPressed: () => viewModel.addCard(card),
                      backgroundColor: AppTheme.magicColor,
                      child: const Icon(Icons.add, size: 16),
                    ),
                  ],
                ),
              ),
              // Quantity badge
              if (quantity > 0)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.magicColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Text(
                      '$quantity',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCardWidget(Card card) {
    return Material(
      elevation: 8,
      shadowColor: AppTheme.magicColor.withOpacity(0.3),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppTheme.magicColor.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                ),
                child: card.imageUrl != null
                    ? ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                        child: Image.network(
                          card.imageUrl!,
                          fit: BoxFit.contain,
                        ),
                      )
                    : const Icon(Icons.auto_awesome, size: 32),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                card.name,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.magicColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeckList() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Consumer<DeckBuildViewModel>(
        builder: (context, viewModel, child) {
          return Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Deck Cards (${viewModel.totalCards})',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.magicColor,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: viewModel.deckCards.length,
                    itemBuilder: (context, index) {
                      final deckCard = viewModel.deckCards[index];
                      return ListTile(
                        leading: Text(
                          '${deckCard.quantity}x',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.magicColor,
                              ),
                        ),
                        title: Text(deckCard.card.name),
                        subtitle: Text(deckCard.card.typeLine),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () =>
                                  viewModel.removeCard(deckCard.card),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () => viewModel.addCard(deckCard.card),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              color: Theme.of(context).colorScheme.error,
                              onPressed: () =>
                                  viewModel.removeAllCopies(deckCard.card),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _saveDeck() async {
    final viewModel = widget.viewModel;

    MagicDialog.showLoading(context: context, title: 'Saving deck...');

    final success = await viewModel.saveDeck();

    if (!mounted) return;
    pop(); // Close loading dialog

    if (success) {
      await MagicDialog.showSuccess(
        context: context,
        title: 'Deck saved!',
        message: 'Your deck has been saved successfully.',
      );
      if (!mounted) return;
      pop(); // Go back
    } else {
      MagicDialog.showError(
        context: context,
        title: 'Error saving deck',
        message: viewModel.errorMessage ?? 'Unknown error',
      );
    }
  }
}
