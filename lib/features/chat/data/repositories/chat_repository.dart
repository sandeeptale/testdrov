import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project_aether/features/chat/domain/models/message.dart';

class ChatRepository {
  final FirebaseFirestore _firestore;
  
  ChatRepository(this._firestore);

  /// Streams the latest messages with pagination to avoid massive read costs.
  /// Cost strategy: We limit to 50 messages, order descending. 
  /// In a production environment with 10k users, we would shard by roomId 
  /// and only subscribe to messages after a specific timestamp, caching the rest.
  Stream<List<Message>> getLatestMessages() {
    return _firestore
        .collection('chats')
        .orderBy('timestamp', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Message(
          id: doc.id,
          userId: data['userId'] as String? ?? 'Unknown',
          text: data['text'] as String? ?? '',
          timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
        );
      }).toList();
    });
  }

  Future<void> sendMessage(String userId, String text) async {
    await _firestore.collection('chats').add({
      'userId': userId,
      'text': text,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
