import 'package:flutter/material.dart';
import 'package:magic/domain/models/deck_card.dart';
import 'package:magic/ui/core/themes/app_theme.dart';
import 'package:magic/ui/core/ui/card_details.dart';
import 'package:magic/ui/deck_view/view_models/deck_view_view_model.dart';
import 'package:magic/utils/stack_navigator.dart';
import 'package:provider/provider.dart';

class DeckViewScreen extends StatelessWidget {
  final DeckViewViewModel viewModel;

  const DeckViewScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<DeckViewViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            appBar: AppBar(title: Text(vm.deckName)),
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Row(
                    children: [
                      _statChip(
                        context,
                        Icons.layers,
                        '${vm.totalCards} cards',
                      ),
                      const SizedBox(width: 12),
                      _statChip(
                        context,
                        Icons.auto_awesome,
                        '${vm.uniqueCards} unique',
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: vm.deck.cards.isEmpty
                      ? const Center(child: Text('No cards in this deck'))
                      : GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                childAspectRatio: 0.68,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                          itemCount: vm.deck.cards.length,
                          itemBuilder: (context, index) {
                            return _CardTile(deckCard: vm.deck.cards[index]);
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

  Widget _statChip(BuildContext context, IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.magicColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.magicColor.withValues(alpha: 0.3)),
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
}

class _CardTile extends StatelessWidget {
  final DeckCard deckCard;

  const _CardTile({required this.deckCard});

  @override
  Widget build(BuildContext context) {
    final card = deckCard.card;

    return GestureDetector(
      onTap: () => push(CardDetails(card: card)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Card image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: card.imageUrl != null
                ? Image.network(
                    card.imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, _, __) => _placeholder(context),
                    loadingBuilder: (context, child, progress) =>
                        progress == null ? child : _placeholder(context),
                  )
                : _placeholder(context),
          ),

          // Quantity badge (only shown when > 1)
          if (deckCard.quantity > 1)
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'x${deckCard.quantity}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _placeholder(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.auto_awesome,
            size: 28,
            color: AppTheme.magicColor.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              deckCard.card.name,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
