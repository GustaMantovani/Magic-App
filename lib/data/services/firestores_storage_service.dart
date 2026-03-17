import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:magic/domain/model/deck.dart';
import 'package:magic/utils/result.dart';
import 'package:magic/domain/model/user.dart' as user;

class FirestoresStorageService {
  static const String _USERS_COLLECTION_PATH = 'users';
  static const String _DECKS_SUBCOLLECTION = 'decks';

  Future<Result<void>> saveUser(user.User appUser) async {
    final user = FirebaseAuth.instance.currentUser;

    final uid = user!.uid;

    await FirebaseFirestore.instance
        .collection(_USERS_COLLECTION_PATH)
        .doc(uid)
        .set(appUser.toUserData());

    return Ok(null);
  }

  Future<Result<void>> saveUserName(String name) async {
    try {
      await FirebaseAuth.instance.currentUser?.updateDisplayName(name);
      return Ok(null);
    } on FirebaseAuthException catch (e) {
      return Error(e);
    }
  }

  Future<User?> getCurrentUser() async {
    final user = FirebaseAuth.instance.currentUser;
    return user;
  }

  /// Salva um deck como subcoleção do usuário
  /// Estrutura: users/{userId}/decks/{deckId}
  Future<Result<void>> saveDeck(Deck deck) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return Error(Exception('No user logged in'));
    }

    try {
      final deckRef = FirebaseFirestore.instance
          .collection(_USERS_COLLECTION_PATH)
          .doc(currentUser.uid)
          .collection(_DECKS_SUBCOLLECTION)
          .doc(deck.id);

      await deckRef.set(deck.toJson(), SetOptions(merge: true));

      return Ok(null);
    } on FirebaseException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(e);
    }
  }

  /// Lista todos os decks do usuário atual
  Future<Result<List<Deck>>> getUserDecks() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return Error(Exception('No user logged in'));
    }

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection(_USERS_COLLECTION_PATH)
          .doc(currentUser.uid)
          .collection(_DECKS_SUBCOLLECTION)
          .get();

      final decks = snapshot.docs
          .map((doc) => Deck.fromJson(doc.data()))
          .toList();

      return Ok(decks);
    } on FirebaseException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(e);
    }
  }

  /// Stream de decks do usuário atual em tempo real
  Stream<List<Deck>> getUserDecksStream() {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return Stream.value([]);
    }

    return FirebaseFirestore.instance
        .collection(_USERS_COLLECTION_PATH)
        .doc(currentUser.uid)
        .collection(_DECKS_SUBCOLLECTION)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Deck.fromJson(doc.data())).toList(),
        );
  }

  /// Busca um deck específico pelo ID
  Future<Result<Deck>> getDeckById(String deckId) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return Error(Exception('No user logged in'));
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection(_USERS_COLLECTION_PATH)
          .doc(currentUser.uid)
          .collection(_DECKS_SUBCOLLECTION)
          .doc(deckId)
          .get();

      if (!doc.exists) {
        return Error(Exception('Deck not found'));
      }

      final deck = Deck.fromJson(doc.data()!);
      return Ok(deck);
    } on FirebaseException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(e);
    }
  }

  /// Deleta um deck específico
  Future<Result<void>> deleteDeck(String deckId) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return Error(Exception('No user logged in'));
    }

    try {
      await FirebaseFirestore.instance
          .collection(_USERS_COLLECTION_PATH)
          .doc(currentUser.uid)
          .collection(_DECKS_SUBCOLLECTION)
          .doc(deckId)
          .delete();

      return Ok(null);
    } on FirebaseException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(e);
    }
  }
}
