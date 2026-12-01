import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceModel {
  final String id;
  final String uid;
  final String title;
  final String description;
  final String icon;

  ServiceModel({
    required this.id,
    required this.uid,
    required this.title,
    required this.description,
    required this.icon,
  });

  factory ServiceModel.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? {};
    return ServiceModel(
      id: doc.id,
      uid: d['uid'] ?? '',
      title: d['title'] ?? '',
      description: d['description'] ?? '',
      icon: d['icon'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'title': title,
        'description': description,
        'icon': icon,
      };
}
