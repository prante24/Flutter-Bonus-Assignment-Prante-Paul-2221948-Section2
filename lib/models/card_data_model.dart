import 'package:flutter/widgets.dart';

class CardDataModel {
  final String id; // Required for Firebase CRUD
  final String title;
  final String subtitle;
  final IconData? icon;

  CardDataModel({
    this.id = '', 
    required this.title, 
    required this.subtitle, 
    this.icon,
  });

  // Factory to create model from Firestore document
  factory CardDataModel.fromFirestore(Map<String, dynamic> data, String id) {
    return CardDataModel(
      id: id,
      title: data['title'] ?? '',
      subtitle: data['subtitle'] ?? '',
    );
  }

  // Method to convert model to Map for saving to Firebase
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'subtitle': subtitle,
      'createdAt': DateTime.now().toIso8601String(), // Useful for sorting
    };
  }
}