import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../core/helper/cache/cache_helper.dart';
import '../data/model/chat_message.dart';
import '../data/model/chat_conversation.dart';
import '../data/repo/chat_repo.dart';
import 'chat_states.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepo repo;

  ChatCubit(this.repo) : super(ChatInitial());

  static ChatCubit get(context) => BlocProvider.of(context);

  List<ChatMessage> currentMessages = [];
  List<ChatConversation> history = [];

  static const String _historyKey = 'chat_history';

  void loadHistory() {
    final raw = CacheHelper().getData(key: _historyKey);
    if (raw != null) {
      final List decoded = jsonDecode(raw);
      history = decoded
          .map((e) => ChatConversation.fromJson(e))
          .toList();
    }
    emit(ChatHistoryLoaded(history));
  }

  Future<void> sendMessage(
      String message,
      ) async {

    currentMessages.add(

      ChatMessage(

        role: 'user',

        content: message,

        time: DateTime.now(),
      ),
    );

    if (!isClosed) {

      emit(ChatLoading());
    }

    final result =
    await repo.sendMessage(
      message: message,
    );

    result.fold(

          (error) {

        if (!isClosed) {

          emit(
            ChatError(error),
          );
        }
      },

          (response) {

        currentMessages.add(response);

        if (!isClosed) {

          emit(
            ChatSuccess(
              List.from(
                currentMessages,
              ),
            ),
          );
        }
      },
    );
  }

  Future<void> startNewConversation() async {
    if (currentMessages.isNotEmpty) {
      await _saveCurrentConversation();
    }
    currentMessages = [];
    emit(ChatInitial());
  }

  Future<void> _saveCurrentConversation() async {
    if (currentMessages.isEmpty) return;

    final title = currentMessages.first.content.length > 40
        ? '${currentMessages.first.content.substring(0, 40)}...'
        : currentMessages.first.content;

    final conversation = ChatConversation(
      id: const Uuid().v4(),
      title: title,
      createdAt: DateTime.now(),
      messages: List.from(currentMessages),
    );

    history.insert(0, conversation);

    if (history.length > 20) {
      history = history.take(20).toList();
    }

    await CacheHelper().setData(
      key: _historyKey,
      value: jsonEncode(history.map((c) => c.toJson()).toList()),
    );
  }

  void loadConversation(ChatConversation conversation) {
    currentMessages = List.from(conversation.messages);
    emit(ChatSuccess(List.from(currentMessages)));
  }

  Future<void> deleteConversation(String id) async {
    history.removeWhere((c) => c.id == id);
    await CacheHelper().setData(
      key: _historyKey,
      value: jsonEncode(history.map((c) => c.toJson()).toList()),
    );
    emit(ChatHistoryLoaded(List.from(history)));
  }
}