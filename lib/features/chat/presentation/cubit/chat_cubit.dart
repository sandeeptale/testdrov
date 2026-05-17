import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:project_aether/features/chat/domain/models/message.dart';
import 'package:project_aether/features/chat/data/repositories/chat_repository.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object> get props => [];
}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<Message> messages;
  const ChatLoaded(this.messages);

  @override
  List<Object> get props => [messages];
}

class ChatError extends ChatState {
  final String error;
  const ChatError(this.error);

  @override
  List<Object> get props => [error];
}

class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _chatRepository;
  StreamSubscription<List<Message>>? _subscription;

  ChatCubit(this._chatRepository) : super(ChatLoading()) {
    _subscription = _chatRepository.getLatestMessages().listen(
      (messages) {
        emit(ChatLoaded(messages));
      },
      onError: (error) {
        emit(ChatError(error.toString()));
      },
    );
  }

  Future<void> sendMessage(String userId, String text) async {
    if (text.trim().isEmpty) return;
    try {
      await _chatRepository.sendMessage(userId, text);
    } catch (e) {
      // Avoid empty catch by at least logging or handling
      emit(ChatError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
