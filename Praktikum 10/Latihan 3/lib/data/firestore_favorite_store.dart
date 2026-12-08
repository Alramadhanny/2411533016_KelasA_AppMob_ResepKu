import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:resepku/data/favorite_database.dart';
import 'package:resepku/models/favorite.dart';
import 'package:resepku/models/recipe.dart';

/// FavoriteStore dengan Cloud Firestore (Latihan 3, bonus).
/// Favorit disimpan di `users/{uid}/favorites/{recipeId}`, sehingga
/// favorit mengikuti akun, bukan HP. Kontraknya sama persis dengan
/// FavoriteDatabase (getAll, insert, updateNote, delete, deleteAll,
/// incrementCooked), termasuk field `note` dan `cooked_count` dari Modul 9.
class FirestoreFavoriteStore implements FavoriteStore {
  FirestoreFavoriteStore({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _db = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  String? get _uid => _auth.currentUser?.uid;

  CollectionReference<Map<String, dynamic>>? get _col {
    final uid = _uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid).collection('favorites');
  }

  @override
  Future<List<Favorite>> getAll() async {
    final col = _col;
    if (col == null) return [];
    final snap = await col.orderBy('saved_at', descending: true).get();
    return snap.docs.map((d) => Favorite.fromMap(d.data())).toList();
  }

  @override
  Future<void> insert(Favorite favorite) async {
    final col = _col;
    if (col == null) return;
    await col.doc('${favorite.recipe.id}').set(favorite.toMap());
  }

  @override
  Future<void> updateNote(int id, String note) async {
    final col = _col;
    if (col == null) return;
    await col.doc('$id').update({'note': note});
  }

  @override
  Future<void> delete(int id) async {
    final col = _col;
    if (col == null) return;
    await col.doc('$id').delete();
  }

  @override
  Future<void> deleteAll() async {
    final col = _col;
    if (col == null) return;
    final snap = await col.get();
    final batch = _db.batch();
    for (final d in snap.docs) {
      batch.delete(d.reference);
    }
    await batch.commit();
  }

  @override
  Future<void> incrementCooked(int id) async {
    final col = _col;
    if (col == null) return;
    await col.doc('$id').update({'cooked_count': FieldValue.increment(1)});
  }
}
