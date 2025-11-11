import 'package:flutter/material.dart';
import 'package:magic/data/repositories/cards/card_remote_repository.dart';
import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/data/services/scryfall_api_service.dart';
import 'package:magic/ui/cards/ui/cards_screen.dart';
import 'package:magic/ui/cards/view_model/cards_view_model.dart';
import 'package:provider/provider.dart';
import 'package:scryfall_api/scryfall_api.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<ScryfallApiClient>(create: (context) => ScryfallApiClient()),
        Provider<ScryfallApiService>(
          create: (context) => ScryfallApiService(context.read()),
        ),
        Provider<CardRepository>(
          create: (context) => CardRemoteRepository(context.read()),
        ),
        ChangeNotifierProvider<CardsViewModel>(
          create: (context) => CardsViewModel(context.read()),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        body: Center(
          child: CardsScreen(viewModel: context.read<CardsViewModel>()),
        ),
      ),
    );
  }
}
