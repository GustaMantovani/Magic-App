import 'package:flutter/material.dart';
import 'package:magic/domain/model/card.dart' as magic;
import 'package:magic/ui/core/themes/app_theme.dart';

class MagicCardWidget extends StatelessWidget {
  final magic.Card card;
  final VoidCallback? onTap;

  const MagicCardWidget({super.key, required this.card, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shadowColor: AppTheme.magicColor.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 180,
          height: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).colorScheme.surface,
                Theme.of(context).colorScheme.surface.withOpacity(0.9),
              ],
            ),
            border: Border.all(
              color: AppTheme.magicColor.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image area
              Container(
                height: 120,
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
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              _buildPlaceholder(context),
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return _buildPlaceholder(context);
                          },
                        ),
                      )
                    : _buildPlaceholder(context),
              ),

              // Card info
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Card name
                      Text(
                        card.name,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.magicColor,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 4),

                      // Mana cost
                      if (card.manaCost != null && card.manaCost!.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.magicColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            card.manaCost!,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  color: AppTheme.magicColor,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),

                      const SizedBox(height: 6),

                      // Type line
                      Text(
                        card.typeLine,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const Spacer(),

                      // Colors and rarity row
                      Row(
                        children: [
                          // Colors indicator
                          if (card.colors.isNotEmpty)
                            Wrap(
                              spacing: 2,
                              children: getCardColors().take(3).map((color) {
                                return Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: color,
                                  ),
                                );
                              }).toList(),
                            ),

                          const Spacer(),

                          // Rarity
                          if (card.rarity != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: getCardRarityColor().withOpacity(0.2),
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: Text(
                                card.rarity![0].toUpperCase(),
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: getCardRarityColor(),
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Center(
        child: Icon(
          Icons.auto_awesome,
          size: 32,
          color: AppTheme.magicColor.withOpacity(0.5),
        ),
      ),
    );
  }

  static Color getColorForMana(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'white':
      case 'w':
        return Colors.white;
      case 'blue':
      case 'u':
        return Colors.blue;
      case 'black':
      case 'b':
        return Colors.black87;
      case 'red':
      case 'r':
        return Colors.red;
      case 'green':
      case 'g':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  List<Color> getCardColors() {
    return card.colors
        .map((color) => MagicCardWidget.getColorForMana(color))
        .toList();
  }

  static Color getRarityColor(String rarity) {
    switch (rarity.toLowerCase()) {
      case 'common':
        return Colors.grey;
      case 'uncommon':
        return Colors.green;
      case 'rare':
        return Colors.amber;
      case 'mythic':
      case 'mythic_rare':
        return Colors.deepOrange;
      default:
        return Colors.grey;
    }
  }

  Color getCardRarityColor() {
    return card.rarity != null
        ? MagicCardWidget.getRarityColor(card.rarity!)
        : Colors.grey;
  }
}
