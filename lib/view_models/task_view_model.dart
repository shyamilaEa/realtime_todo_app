import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskViewModel extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Task> tasks = [];

  void fetchTasks(String userId) {
    _firestore
        .collection('users')
        .doc(userId)
        .collection('tasks')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      tasks = snapshot.docs.map((doc) => Task.fromMap(doc.data(), doc.id)).toList();
      notifyListeners();
    });
  }

  Future<void> addTask(Task task) async {
    await _firestore
        .collection('users')
        .doc(task.ownerId)
        .collection('tasks')
        .add(task.toMap());
  }

  Future<void> updateTask(Task task) async {
    await _firestore
        .collection('users')
        .doc(task.ownerId)
        .collection('tasks')
        .doc(task.id)
        .update(task.toMap());
  }

  Future<void> deleteTask(Task task) async {
    await _firestore
        .collection('users')
        .doc(task.ownerId)
        .collection('tasks')
        .doc(task.id)
        .delete();
  }
}
