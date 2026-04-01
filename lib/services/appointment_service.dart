import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AppointmentService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String> createAppointment({
    required String patientName,
    required String patientPhone,
    required String ageRange,
    required String? gender,
    required String problem,
    required String doctorName,
    required String doctorSpecialty,
    required String? doctorImage,
    required String session,
    required String time,
    required String service,
    required int price,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      final appointmentData = {
        'userId': user.uid,
        'userEmail': user.email,
        'patientName': patientName,
        'patientPhone': patientPhone,
        'ageRange': ageRange,
        'gender': gender ?? 'Not specified',
        'problem': problem,
        'doctorName': doctorName,
        'doctorSpecialty': doctorSpecialty,
        'doctorImage': doctorImage,
        'session': session,
        'time': time,
        'service': service,
        'price': price,
        'status': 'pending', 
        'paymentStatus': 'pending', 
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _firestore
          .collection('appointments')
          .add(appointmentData);

      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create appointment: $e');
    }
  }

  Stream<QuerySnapshot> getUserAppointments() {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User not authenticated');
    }

    
    return _firestore
        .collection('appointments')
        .where('userId', isEqualTo: user.uid)
        .snapshots();
    
    
  }

  Future<void> updatePaymentStatus(String appointmentId, String status) async {
    try {
      await _firestore.collection('appointments').doc(appointmentId).update({
        'paymentStatus': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to update payment status: $e');
    }
  }

  Future<void> updateAppointmentStatus(String appointmentId, String status) async {
    try {
      await _firestore.collection('appointments').doc(appointmentId).update({
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to update appointment status: $e');
    }
  }

  Future<DocumentSnapshot> getAppointment(String appointmentId) async {
    try {
      return await _firestore
          .collection('appointments')
          .doc(appointmentId)
          .get();
    } catch (e) {
      throw Exception('Failed to get appointment: $e');
    }
  }

  Future<void> deleteAppointment(String appointmentId) async {
    try {
      await _firestore.collection('appointments').doc(appointmentId).delete();
    } catch (e) {
      throw Exception('Failed to delete appointment: $e');
    }
  }
}