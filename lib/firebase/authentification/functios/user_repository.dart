import 'package:best_app/firebase/authentification/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class UserRepository {
  final db = FirebaseFirestore.instance;

  createUser(UserModel user) async {
    try {
      DocumentReference docRef =
          await db.collection("users").add(user.toJason());
      if (kDebugMode) {
        print("User added with ID: ${docRef.id}");
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error adding user: $e");
      }
      rethrow; // Rethrow the error to handle it in the calling code if needed.
    }
  }
}
