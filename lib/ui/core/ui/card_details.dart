import 'package:flutter/material.dart';
import 'package:magic/domain/models/card.dart' as magic;
import 'package:magic/ui/core/themes/app_theme.dart';
import 'package:magic/utils/card.dart';

class CardDetails extends StatelessWidget {
  final magic.Card card;

  const CardDetails({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          card.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Image
            Center(
              child: Container(
                constraints: const BoxConstraints(
                  maxHeight: 400,
                  maxWidth: 300,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.magicColor.withValues(alpha: 0.4),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: card.imageUrl != null
                      ? Image.network(
                          card.imageUrl!,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              _buildImagePlaceholder(),
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return _buildImagePlaceholder();
                          },
                        )
                      : _buildImagePlaceholder(),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Card Details
            Card(
              elevation: 8,
              shadowColor: AppTheme.magicColor.withValues(alpha: 0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name and Mana Cost Row
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            card.name,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.magicColor,
                                ),
                          ),
                        ),
                        if (card.manaCost != null && card.manaCost!.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.magicColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppTheme.magicColor.withValues(
                                  alpha: 0.3,
                                ),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              card.manaCost!,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: AppTheme.magicColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Type Line
                    _buildDetailSection(
                      context,
                      'Type',
                      card.typeLine,
                      Icons.category_outlined,
                    ),

                    if (card.oracleText != null &&
                        card.oracleText!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      _buildDetailSection(
                        context,
                        'Oracle Text',
                        card.oracleText!,
                        Icons.description_outlined,
                      ),
                    ],

                    const SizedBox(height: 16),

                    // Colors and Rarity Row
                    Row(
                      children: [
                        // Colors
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.palette_outlined,
                                    size: 20,
                                    color: AppTheme.magicColor,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Colors',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.magicColor,
                                        ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (card.colors.isNotEmpty)
                                Wrap(
                                  spacing: 8,
                                  children:
                                      MagicCardUtils.getColorsFromCard(card)
                                          .map(
                                            (color) => Container(
                                              width: 24,
                                              height: 24,
                                              decoration: BoxDecoration(
                                                color: color,
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: Colors.white,
                                                  width: 2,
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withValues(alpha: 0.2),
                                                    blurRadius: 4,
                                                    offset: const Offset(0, 2),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                          .toList(),
                                )
                              else
                                Text(
                                  'Colorless',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant,
                                      ),
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 20),

                        // Rarity
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.star_outline,
                                  size: 20,
                                  color: AppTheme.magicColor,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Rarity',
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.magicColor,
                                      ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: MagicCardUtils.getRarityColorFromCard(
                                  card,
                                ).withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: MagicCardUtils.getRarityColorFromCard(
                                    card,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                card.rarity?.toUpperCase() ?? 'UNKNOWN',
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(
                                      color:
                                          MagicCardUtils.getRarityColorFromCard(
                                            card,
                                          ),
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    if (card.setCode != null) ...[
                      const SizedBox(height: 16),
                      _buildDetailSection(
                        context,
                        'Set',
                        card.setCode!.toUpperCase(),
                        Icons.collections_outlined,
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      height: 400,
      width: 300,
      decoration: BoxDecoration(
        color: AppTheme.magicColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_awesome,
              size: 64,
              color: AppTheme.magicColor.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'Image not available',
              style: TextStyle(
                color: AppTheme.magicColor.withValues(alpha: 0.7),
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection(
    BuildContext context,
    String title,
    String content,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: AppTheme.magicColor),
            const SizedBox(width: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.magicColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
