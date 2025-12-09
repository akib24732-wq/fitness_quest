import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // User related methods
  Future<void> createUser(String userId, Map<String, dynamic> userData) async {
    await _firestore.collection('users').doc(userId).set(userData);
  }

  Future<DocumentSnapshot> getUserProfile(String userId) async {
    return await _firestore.collection('users').doc(userId).get();
  }

  Future<void> updateUserProfile(
      String userId, Map<String, dynamic> data) async {
    await _firestore.collection('users').doc(userId).update(data);
  }

  // Workout related methods
  Future<List<QueryDocumentSnapshot>> getWorkouts() async {
    QuerySnapshot snapshot = await _firestore.collection('workouts').get();
    return snapshot.docs;
  }

  Future<DocumentSnapshot> getWorkoutById(String workoutId) async {
    return await _firestore.collection('workouts').doc(workoutId).get();
  }

  // User workout progress methods
  Future<void> saveWorkoutProgress(
      String userId, Map<String, dynamic> progressData) async {
    // print statement removed for production
    // print statement removed for production

    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('workout_history')
          .add({
        ...progressData,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // print statement removed for production
    } catch (e) {
      // print statement removed for production
      rethrow;
    }
  }

  Future<List<QueryDocumentSnapshot>> getUserWorkoutHistory(
      String userId) async {
    // print statement removed for production
    
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('workout_history')
          .orderBy('timestamp', descending: true)
          .get();
          
      // print statement removed for production
      
      return snapshot.docs;
    } catch (e) {
      // print statement removed for production
      rethrow;
    }
  }

  // User fitness stats methods
  Future<void> updateUserStats(
      String userId, Map<String, dynamic> statsData) async {
    // print statement removed for production
    // print statement removed for production
    try {
      // Save to stats subcollection (matches security rules)
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('stats')
          .doc('current')
          .set(statsData, SetOptions(merge: true));
      // print statement removed for production
    } catch (e) {
      // print statement removed for production
      rethrow;
    }
  }

  Future<DocumentSnapshot> getUserStats(String userId) async {
    // print statement removed for production
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('stats')
          .doc('current')
          .get();
      // print statement removed for production
      if (snapshot.exists) {
        // final data = snapshot.data() as Map<String, dynamic>;
        // print statement removed for production
      }
      return snapshot;
    } catch (e) {
      // print statement removed for production
      rethrow;
    }
  }

  // Fitness tips methods
  Future<List<QueryDocumentSnapshot>> getFitnessTips() async {
    QuerySnapshot snapshot = await _firestore.collection('fitness_tips').get();
    return snapshot.docs;
  }
}

