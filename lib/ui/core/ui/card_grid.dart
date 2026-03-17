import 'package:flutter/material.dart' hide Card;
import 'package:magic/domain/models/card.dart';
import 'package:magic/ui/core/ui/card_widget.dart';

class CardGrid extends StatelessWidget {
  final int cardCount;
  final List<Card> cards;
  final void Function(Card card) oncardTap;

  const CardGrid({
    super.key,
    required this.cardCount,
    required this.cards,
    required this.oncardTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.47,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: cardCount,
      itemBuilder: (context, index) {
        final card = cards[index];
        return MagicCardWidget(card: card, onTap: () => oncardTap(card));
      },
    );
  }
}
