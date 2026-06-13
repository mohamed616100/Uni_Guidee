import '../data/model/chat_conversation.dart';
import '../data/model/chat_message.dart';

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatSuccess extends ChatState {
  final List<ChatMessage> messages;
  ChatSuccess(this.messages);
}

class ChatError extends ChatState {
  final String error;
  ChatError(this.error);
}

class ChatHistoryLoaded extends ChatState {
  final List<ChatConversation> conversations;
  ChatHistoryLoaded(this.conversations);
}