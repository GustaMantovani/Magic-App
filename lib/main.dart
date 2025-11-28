import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:magic/data/repositories/cards/card_remote_repository.dart';
import 'package:magic/data/repositories/cards/card_repository.dart';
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
        Provider<AuthApiService>(create: (context) => AuthApiService()),
        Provider<AuthRepository>(
          create: (context) => AuthRemoteRepository(context.read()),
        ),
        ChangeNotifierProvider<AuthViewModel>(
          create: (context) => AuthViewModel(context.read()),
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
        Provider<AuthApiService>(create: (context) => AuthApiService()),
        Provider<AuthRepository>(
          create: (context) => AuthRemoteRepository(context.read()),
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
      home: StreamBuilder<User?>(
        stream: context.read<AuthRepository>().authStateChanges(),
        builder: (BuildContext context, AsyncSnapshot<User?> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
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
      ),
    );
  }
}
