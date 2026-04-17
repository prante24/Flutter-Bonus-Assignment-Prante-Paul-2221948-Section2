import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/card_data_model.dart';

class TaskManagementProvider with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  
  // This list will now hold real data from Firebase instead of dummy data
  List<CardDataModel> _tasks = [];

  List<CardDataModel> get tasks => _tasks;

  // 1. READ: This listens to your Firestore collection in real-time
  // Whenever you add or delete a task in the cloud, the UI will update instantly
  void listenToTasks() {
    _db.collection('tasks')
      .orderBy('createdAt', descending: true)
      .snapshots()
      .listen((snapshot) {
        _tasks = snapshot.docs.map((doc) {
          return CardDataModel.fromFirestore(
            doc.data() as Map<String, dynamic>, 
            doc.id,
          );
        }).toList();
        
        notifyListeners(); // This tells Flutter to rebuild the UI
      });
  }

  // 2. CREATE: This is called by your Add Task page
  Future<void> addTaskExternal(CardDataModel task) async {
    try {
      await _db.collection('tasks').add(task.toMap());
    } catch (e) {
      debugPrint("Error adding task: $e");
    }
  }

  // 3. DELETE: This is called by the red trash icon in your UI Page
  Future<void> deleteTask(String id) async {
    try {
      await _db.collection('tasks').doc(id).delete();
    } catch (e) {
      debugPrint("Error deleting task: $e");
    }
  }

  // 4. UPDATE: You can use this for the bonus 'Edit' requirement
  Future<void> updateTask(String id, String newTitle) async {
    try {
      await _db.collection('tasks').doc(id).update({'title': newTitle});
    } catch (e) {
      debugPrint("Error updating task: $e");
    }
  }
}