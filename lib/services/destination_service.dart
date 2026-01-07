import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/destination.dart';
import '../models/activity.dart';

class DestinationService {
  final _db = FirebaseFirestore.instance;

  Future<List<Destination>> getDestinations() async {
    final snapshot = await _db.collection('destinations').get();

    return snapshot.docs
        .map((doc) => Destination.fromFirestore(doc.data(), doc.id))
        .toList();
  }
  Future<List<Activity>> getActivities() async {
    final snapshot = await _db.collection('activities').get();
    return snapshot.docs
        .map((doc) => Activity.fromFirestore(doc.data(), doc.id))
        .toList();
  }
}
