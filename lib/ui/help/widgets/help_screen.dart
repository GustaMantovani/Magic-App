import 'package:flutter/material.dart';
import 'package:magic/ui/core/themes/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  // Seções de ajuda
  static const _appName = 'Magic App';
  static const _appDescription = 'A Magic: The Gathering deck builder app';

  // Links úteis
  static const _usefulLinks = [
    (
      title: 'Official Magic Website',
      url: 'https://magic.wizards.com/',
      description: 'Official Wizards of the Coast Magic website',
      icon: Icons.web,
    ),
    (
      title: 'MTG Arena',
      url: 'https://magic.wizards.com/en/mtgarena',
      description: 'Play Magic: The Gathering online',
      icon: Icons.sports_esports,
    ),
    (
      title: 'Scryfall',
      url: 'https://scryfall.com/',
      description: 'Advanced card search and database',
      icon: Icons.search,
    ),
    (
      title: 'EDH/Commander Rules',
      url: 'https://mtgcommander.net/index.php/rules/',
      description: 'Official Commander format rules',
      icon: Icons.gavel,
    ),
    (
      title: 'MTG Goldfish',
      url: 'https://www.mtggoldfish.com/',
      description: 'Metagame analysis and deck lists',
      icon: Icons.trending_up,
    ),
    (
      title: 'Channel Fireball',
      url: 'https://www.channelfireball.com/',
      description: 'Strategy articles and tournament coverage',
      icon: Icons.article,
    ),
  ];

  // Seções de ajuda do app
  static const _helpSections = [
    (
      title: 'Creating Decks',
      icon: Icons.add_circle_outline,
      content: [
        'Tap the + button on the Decks screen to create a new deck',
        'Give your deck a name',
        'Search for cards using the search bar',
        'Tap the + button on a card to add it to your deck',
        'View your deck list by tapping the list icon',
        'Save your deck when you\'re done',
      ],
    ),
    (
      title: 'Editing Decks',
      icon: Icons.edit,
      content: [
        'Tap the edit icon on any deck card',
        'Add or remove cards as needed',
        'The deck automatically updates when you save',
      ],
    ),
    (
      title: 'Deck Validation',
      icon: Icons.check_circle_outline,
      content: [
        'Decks must have at least 60 cards',
        'Maximum of 4 copies of any card (except basic lands)',
        'Validation status is shown at the top of the deck builder',
      ],
    ),
    (
      title: 'Searching Cards',
      icon: Icons.search,
      content: [
        'Use the search bar to find specific cards',
        'Search by card name, type, or text',
        'Tap on a card to view its full details',
      ],
    ),
    (
      title: 'Card Colors',
      icon: Icons.palette,
      content: [
        'White (W) - Protection and order',
        'Blue (U) - Control and card draw',
        'Black (B) - Destruction and graveyard',
        'Red (R) - Damage and chaos',
        'Green (G) - Creatures and growth',
      ],
    ),
    (
      title: 'Card Rarities',
      icon: Icons.star,
      content: [
        'Common (C) - Most frequently found cards',
        'Uncommon (U) - Moderately rare cards',
        'Rare (R) - Harder to find cards',
        'Mythic Rare (M) - Rarest and most powerful',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text('Help & Resources'), elevation: 0),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppTheme.magicColor.withValues(alpha: 0.05),
                Colors.transparent,
              ],
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // App header
                _buildAppHeader(context),
                const SizedBox(height: 32),

                // Help sections
                Text(
                  'How to Use',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.magicColor,
                  ),
                ),
                const SizedBox(height: 16),
                ..._helpSections.map(
                  (section) => _buildHelpSection(
                    context,
                    section.title,
                    section.icon,
                    section.content,
                  ),
                ),

                const SizedBox(height: 32),

                // Useful links
                Text(
                  'Useful Resources',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.magicColor,
                  ),
                ),
                const SizedBox(height: 16),
                ..._usefulLinks.map(
                  (link) => _buildLinkCard(
                    context,
                    link.title,
                    link.url,
                    link.description,
                    link.icon,
                  ),
                ),

                const SizedBox(height: 32),

                // Footer
                _buildFooter(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppHeader(BuildContext context) {
    return Card(
      elevation: 8,
      shadowColor: AppTheme.magicColor.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.magicColor.withValues(alpha: 0.1),
              AppTheme.magicColor.withValues(alpha: 0.05),
            ],
          ),
          border: Border.all(
            color: AppTheme.magicColor.withValues(alpha: 0.2),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.magicColor.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.auto_awesome,
                size: 48,
                color: AppTheme.magicColor,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _appName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.magicColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _appDescription,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpSection(
    BuildContext context,
    String title,
    IconData icon,
    List<String> content,
  ) {
    return Card(
      elevation: 4,
      shadowColor: AppTheme.magicColor.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.magicColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppTheme.magicColor),
          ),
          title: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.magicColor,
            ),
          ),
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: content
                    .map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 6, right: 12),
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: AppTheme.magicColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                item,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLinkCard(
    BuildContext context,
    String title,
    String url,
    String description,
    IconData icon,
  ) {
    return Card(
      elevation: 4,
      shadowColor: AppTheme.magicColor.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _launchUrl(url),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.magicColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppTheme.magicColor, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.magicColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.open_in_new,
                color: AppTheme.magicColor.withValues(alpha: 0.5),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.magicColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(
            Icons.info_outline,
            color: AppTheme.magicColor.withValues(alpha: 0.7),
            size: 32,
          ),
          const SizedBox(height: 12),
          Text(
            'Need more help?',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.magicColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Magic: The Gathering is a trademark of Wizards of the Coast LLC.\nThis app uses the Scryfall API for card data.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String urlString) async {
    final url = Uri.parse(urlString);
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }
}
