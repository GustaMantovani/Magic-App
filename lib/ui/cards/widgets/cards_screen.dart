import 'package:flutter/material.dart' hide Card;
import 'package:magic/domain/models/card.dart';
import 'package:magic/ui/core/ui/card_details.dart';
import 'package:magic/ui/cards/view_models/cards_view_model.dart';
import 'package:magic/ui/core/ui/card_grid.dart';
import 'package:magic/utils/stack_navigator.dart';
import 'package:provider/provider.dart';

class CardsScreen extends StatefulWidget {
  final CardsViewModel viewModel;

  const CardsScreen({super.key, required this.viewModel});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.viewModel.searchQuery;
    widget.viewModel.load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CardsViewModel>(
      builder: (context, viewModel, child) {
        return Column(
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search cards...',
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
                onSubmitted: (value) {
                  viewModel.searchCards(value);
                },
                onChanged: (value) {
                  setState(() {});
                },
              ),
            ),

            // Content area
            Expanded(child: _buildContent(viewModel)),
          ],
        );
      },
    );
  }

  Widget _buildContent(CardsViewModel viewModel) {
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

    if (viewModel.cards.isEmpty && viewModel.searchQuery == '') {
      return const Center(child: Text('Search for cards'));
    }

    if (viewModel.cards.isEmpty) {
      return const Center(child: Text('No cards found'));
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: CardGrid(
        cardCount: viewModel.cards.length,
        cards: viewModel.cards,
        oncardTap: (Card card) => push(CardDetails(card: card)),
      ),
    );
  }
}
