import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';

class SharedTaskViewModel extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Task> sharedTasks = [];

  void fetchSharedTasks(String userId) {
    _firestore
        .collectionGroup('tasks')
        .where('sharedWith', arrayContains: userId)
        .snapshots()
        .listen((snapshot) {
      sharedTasks =
          snapshot.docs.map((doc) => Task.fromMap(doc.data(), doc.id)).toList();
      notifyListeners();
    });
  }

  Future<void> updateSharedTask(Task task) async {
    await _firestore
        .collection('users')
        .doc(task.ownerId)
        .collection('tasks')
        .doc(task.id)
        .update(task.toMap());
  }
}
