import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> _taskRef() {
    final uid = _auth.currentUser!.uid;

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('tasks');
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getTasks() {
    return _taskRef()
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> addTask(String title, String description) async {
    await _taskRef().add({
      'title': title,
      'description': description,
      'createdAt': Timestamp.now(),
    });
  }

  Future<void> updateTask(
    String taskId,
    String title,
    String description,
  ) async {
    await _taskRef().doc(taskId).update({
      'title': title,
      'description': description,
    });
  }

  Future<void> deleteTask(String taskId) async {
    await _taskRef().doc(taskId).delete();
  }
}