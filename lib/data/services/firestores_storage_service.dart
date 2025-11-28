import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:magic/utils/result.dart';
import 'package:magic/domain/model/user.dart' as user;

class FirestoresStorageService {
  Future<Result<void>> saveUser(user.User appUser) async {
    final user = FirebaseAuth.instance.currentUser;

    final uid = user!.uid;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .set(appUser.toUserData());

    return Ok(null);
  }
}
