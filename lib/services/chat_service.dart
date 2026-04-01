import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Obtenir les messages pour un docteur spécifique
  Stream<QuerySnapshot> getMessages(String doctorName) {
    return _firestore
        .collection('chats')
        .doc(doctorName)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }

  // Envoyer un message texte
  Future<void> sendMessage(String doctorName, String text, bool isSender) async {
    await _firestore
        .collection('chats')
        .doc(doctorName)
        .collection('messages')
        .add({
      'text': text,
      'isSender': isSender,
      'type': 'text',
      'timestamp': FieldValue.serverTimestamp(),
      'time': DateTime.now().toString().substring(0, 16), // Format simple
    });
  }

  
}