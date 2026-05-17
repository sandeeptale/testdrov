import 'package:equatable/equatable.dart';

class Message extends Equatable {
  final String id;
  final String userId;
  final String text;
  final DateTime timestamp;

  const Message({
    required this.id,
    required this.userId,
    required this.text,
    required this.timestamp,
  });

  @override
  List<Object> get props => [id, userId, text, timestamp];
}
