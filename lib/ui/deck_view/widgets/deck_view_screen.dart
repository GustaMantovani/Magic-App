import 'package:flutter/material.dart';
import 'package:magic/domain/models/deck_card.dart';
import 'package:magic/ui/core/themes/app_theme.dart';
import 'package:magic/ui/deck_view/view_models/deck_view_view_model.dart';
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
                  padding: const EdgeInsets.all(16.0),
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
                      : ListView(
                          children: vm.cardsByType.entries.map((entry) {
                            return _buildTypeSection(
                              context,
                              entry.key,
                              entry.value,
                            );
                          }).toList(),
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

  Widget _buildTypeSection(
    BuildContext context,
    String type,
    List<DeckCard> cards,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            type,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppTheme.magicColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...cards.map(
          (dc) => ListTile(
            dense: true,
            leading: CircleAvatar(
              radius: 14,
              backgroundColor: AppTheme.magicColor,
              child: Text(
                '${dc.quantity}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(dc.card.name),
            subtitle: Text(dc.card.typeLine),
          ),
        ),
      ],
    );
  }
}
