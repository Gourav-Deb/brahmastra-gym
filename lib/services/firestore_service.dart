import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/trainer_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Stream of all trainers with their entries
  Stream<List<Trainer>> getTrainers() {
    return _db.collection('trainers').snapshots().asyncMap((snapshot) async {
      List<Trainer> trainers = [];
      for (var doc in snapshot.docs) {
        final entriesSnapshot = await _db
            .collection('trainers')
            .doc(doc.id)
            .collection('entries')
            .orderBy('date', descending: true)
            .get();
        
        final entries = entriesSnapshot.docs
            .map((e) => TrainerEntry.fromMap(e.id, e.data()))
            .toList();
            
        trainers.add(Trainer.fromMap(doc.id, doc.data(), entries));
      }
      return trainers;
    });
  }

  // Add a new entry for a trainer
  Future<void> addEntry(String trainerId, TrainerEntry entry) async {
    final batch = _db.batch();
    
    final entryRef = _db
        .collection('trainers')
        .doc(trainerId)
        .collection('entries')
        .doc();
    
    batch.set(entryRef, entry.toMap());
    
    // Update parent trainer doc to trigger snapshot listener
    batch.update(_db.collection('trainers').doc(trainerId), {
      'lastUpdated': FieldValue.serverTimestamp(),
    });

    await batch.commit();
  }

  // Initialize basic trainers if they don't exist
  Future<void> initializeTrainers() async {
    final snapshot = await _db.collection('trainers').get();
    if (snapshot.docs.isEmpty) {
      final names = ['Trainer 1', 'Trainer 2', 'Trainer 3', 'Trainer 4'];
      for (var name in names) {
        await _db.collection('trainers').add({'name': name});
      }
    }
  }
}
