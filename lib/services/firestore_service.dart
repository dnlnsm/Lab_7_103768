import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/service_model.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> _col =
      FirebaseFirestore.instance.collection('services');

  // READ (live stream, so the list refreshes after every change)
  Stream<List<ServiceModel>> streamServices(String uid) {
    return _col.where('uid', isEqualTo: uid).snapshots().map((snap) {
      final list = snap.docs.map(ServiceModel.fromDoc).toList();
      list.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
      return list;
    });
  }

  // CREATE
  Future<void> addService(ServiceModel s) => _col.add({
        ...s.toMap(),
        'createdAt': FieldValue.serverTimestamp(),
      });

  // UPDATE
  Future<void> updateService(ServiceModel s) => _col.doc(s.id).update({
        'title': s.title,
        'description': s.description,
        'icon': s.icon,
        'updatedAt': FieldValue.serverTimestamp(),
      });

  // DELETE
  Future<void> deleteService(String id) => _col.doc(id).delete();
}
