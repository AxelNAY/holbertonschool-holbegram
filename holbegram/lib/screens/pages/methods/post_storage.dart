import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../../auth/methods/user_storage.dart';

class PostStorage {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> uploadPost(
    String caption,
    String uid,
    String username,
    String profImage,
    Uint8List image,
  ) async {
    try {
      String postId = const Uuid().v1();

      String postUrl = await StorageMethods().uploadImageToStorage(
        true,
        'posts',
        image,
      );

      await _firestore.collection('posts').doc(postId).set({
        'caption': caption,
        'uid': uid,
        'username': username,
        'profImage': profImage,
        'postId': postId,
        'postUrl': postUrl,
        'datePublished': DateTime.now(),
        'likes': [],
      });

      return 'Ok';
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> deletePost(String postId, String publicId) async {
    await _firestore.collection('posts').doc(postId).delete();
  }

  Future<void> savePost(String postId, String uid) async {
    DocumentSnapshot userSnap =
        await _firestore.collection('users').doc(uid).get();
    List saved = (userSnap.data() as Map<String, dynamic>)['saved'] ?? [];

    if (saved.contains(postId)) {
      await _firestore.collection('users').doc(uid).update({
        'saved': FieldValue.arrayRemove([postId]),
      });
    } else {
      await _firestore.collection('users').doc(uid).update({
        'saved': FieldValue.arrayUnion([postId]),
      });
    }
  }
}
