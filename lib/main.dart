import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:magic/data/repositories/cards/card_remote_repository.dart';
import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/data/repositories/deck/deck_remote_repository.dart';
import 'package:magic/data/repositories/deck/deck_repository.dart';
import 'package:magic/data/services/firestores_storage_service.dart';
import 'package:magic/data/services/scryfall_api_service.dart';
import 'package:magic/ui/cards/view_model/cards_view_model.dart';
import 'package:magic/ui/core/themes/app_theme.dart';
import 'package:magic/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:magic/data/services/auth_api_service.dart';
import 'package:magic/data/repositories/auth/auth_remote_repository.dart';
import 'package:magic/data/repositories/auth/auth_repository.dart';
import 'package:magic/ui/authentication/view_model/auth_view_model.dart';
import 'package:magic/ui/authentication/widgets/auth_screen.dart';
import 'package:magic/ui/deck_build/view_model/deck_build_view_model.dart';
import 'package:magic/ui/decks/view_model/decks_view_model.dart';
import 'package:magic/ui/home/widgets/home_screen.dart';
import 'package:magic/ui/core/view_model/drawer_view_model.dart';
import 'package:magic/ui/core/ui/error_screen.dart';
import 'package:magic/utils/navigation_service.dart';
import 'package:provider/provider.dart';
import 'package:scryfall_api/scryfall_api.dart' as scryfall;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        Provider<scryfall.ScryfallApiClient>(
          create: (context) => scryfall.ScryfallApiClient(),
        ),
        Provider<ScryfallApiService>(
          create: (context) =>
              ScryfallApiService(context.read<scryfall.ScryfallApiClient>()),
        ),
        Provider<FirestoresStorageService>(
          create: (context) => FirestoresStorageService(),
        ),
        Provider<AuthApiService>(create: (context) => AuthApiService()),
        Provider<AuthRepository>(
          create: (context) =>
              AuthRemoteRepository(context.read<AuthApiService>()),
        ),
        Provider<CardRepository>(
          create: (context) =>
              CardRemoteRepository(context.read<ScryfallApiService>()),
        ),
        Provider<DeckRepository>(
          create: (context) =>
              DeckRemoteRepository(context.read<FirestoresStorageService>()),
        ),
        ChangeNotifierProvider<AuthViewModel>(
          create: (context) => AuthViewModel(context.read<AuthRepository>()),
        ),
        ChangeNotifierProvider<DrawerViewModel>(
          create: (context) => DrawerViewModel(context.read<AuthRepository>()),
        ),
        ChangeNotifierProvider<CardsViewModel>(
          create: (context) => CardsViewModel(context.read<CardRepository>()),
        ),
        ChangeNotifierProvider<DecksViewModel>(
          create: (context) => DecksViewModel(context.read<DeckRepository>()),
        ),
        ChangeNotifierProvider<DeckBuildViewModel>(
          create: (context) => DeckBuildViewModel(
            context.read<DeckRepository>(),
            context.read<CardRepository>(),
          ),
        ),
        ChangeNotifierProvider<DecksViewModel>(
          create: (context) => DecksViewModel(context.read<DeckRepository>()),
        ),
        ChangeNotifierProvider<DeckBuildViewModel>(
          create: (context) => DeckBuildViewModel(
            context.read<DeckRepository>(),
            context.read<CardRepository>(),
          ),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  final navigatorKey = NavigationService.navigatorKey;

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Magic App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppTheme.magicColor),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppTheme.magicColor,
          brightness: Brightness.dark,
        ),
      ),
      home: _authHandler(context),
    );
  }
}

Widget _authHandler(BuildContext context) {
  return StreamBuilder<User?>(
    stream: context.read<AuthRepository>().authStateChanges(),
    builder: (BuildContext context, AsyncSnapshot<User?> snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      if (snapshot.hasError) {
        return ErrorScreen(
          title: 'Authentication Error',
          message: snapshot.error.toString(),
        );
      }

      if (snapshot.hasData) {
        return const HomeScreen();
      }

      return const AuthScreen();
    },
  );
}
