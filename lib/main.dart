import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:magic/data/repositories/cards/card_remote_repository.dart';
import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/data/repositories/deck/deck_remote_repository.dart';
import 'package:magic/data/repositories/user/user_remote_repository.dart';
import 'package:magic/data/services/firestores_storage_service.dart';
import 'package:magic/data/repositories/deck/deck_repository.dart';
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
import 'package:magic/ui/user_edit/view_model/user_edit_view_model.dart';
import 'package:magic/data/services/scryfall_http_client.dart';
import 'package:magic/utils/navigation_service.dart';
import 'package:provider/provider.dart';
import 'package:scryfall_api/scryfall_api.dart' as scryfall;
import 'package:magic/domain/model/user.dart' as user;
import 'data/repositories/user/user_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        Provider<scryfall.ScryfallApiClient>(
          create: (context) => scryfall.ScryfallApiClient(
            httpClient: ScryfallHttpClient(),
          ),
        ),
        Provider<AuthApiService>(create: (context) => AuthApiService()),
        Provider<FirestoresStorageService>(
          create: (context) => FirestoresStorageService(),
        ),
        Provider<ScryfallApiService>(
          create: (context) => ScryfallApiService(context.read()),
        ),
        Provider<AuthRepository>(
          create: (context) => AuthRemoteRepository(
            context.read<AuthApiService>(),
            context.read<FirestoresStorageService>(),
          ),
        ),
        Provider<CardRepository>(
          create: (context) => CardRemoteRepository(context.read()),
        ),
        Provider<DeckRepository>(
          create: (context) => DeckRemoteRepository(context.read()),
        ),
        Provider<UserRepository>(
          create: (context) => UserRemoteRepository(context.read()),
        ),
        ChangeNotifierProvider<AuthViewModel>(
          create: (context) => AuthViewModel(context.read<AuthRepository>()),
        ),
        ChangeNotifierProvider<DrawerViewModel>(
          create: (context) => DrawerViewModel(context.read()),
        ),
        ChangeNotifierProvider<UserEditViewModel>(
          create: (context) => UserEditViewModel(context.read()),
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
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      home: _authHandler(context),
    );
  }

  StreamBuilder<User?> _authHandler(BuildContext context) {
    return StreamBuilder<User?>(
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
          user.User().displayName = snapshot.data!.displayName;
          user.User().email = snapshot.data!.email!;
          user.User().photoUrl = snapshot.data!.photoURL;

          // Restart deck stream after user's login
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.read<DecksViewModel>().refresh();
          });

          return const HomeScreen();
        }

        return const AuthScreen();
      },
    );
  }
}
