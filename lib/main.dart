import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:magic/data/repositories/cards/card_remote_repository.dart';
import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/data/services/scryfall_api_service.dart';
import 'package:magic/ui/cards/view_model/cards_view_model.dart';
import 'package:magic/ui/core/themes/app_theme.dart';
import 'package:magic/firebase_options.dart';
import 'package:magic/data/services/auth_api_service.dart';
import 'package:magic/data/repositories/auth/auth_remote_repository.dart';
import 'package:magic/data/repositories/auth/auth_repository.dart';
import 'package:magic/ui/authentication/view_model/auth_view_model.dart';
import 'package:magic/ui/opening/widgets/open_screen.dart';
import 'package:magic/ui/opening/view_model/open_view_model.dart';
import 'package:magic/ui/core/view_model/drawer_view_model.dart';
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
        Provider<AuthApiService>(create: (context) => AuthApiService()),
        Provider<AuthRepository>(
          create: (context) => AuthRemoteRepository(context.read()),
        ),
        ChangeNotifierProvider<AuthViewModel>(
          create: (context) => AuthViewModel(context.read()),
        ),
        ChangeNotifierProvider<OpenViewModel>(
          create: (context) => OpenViewModel(context.read()),
        ),
        ChangeNotifierProvider<DrawerViewModel>(
          create: (context) => DrawerViewModel(context.read()),
        ),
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
      home: OpenScreen(),
    );
  }
}
