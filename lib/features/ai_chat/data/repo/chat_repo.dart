import 'package:dartz/dartz.dart';
import 'package:bloc_statemanagement/core/api/api_consumer.dart';
import 'package:bloc_statemanagement/core/errors/exception.dart';
import '../model/chat_message.dart';

class ChatRepo {
  final ApiConsumer api;

  ChatRepo(this.api);

  Future<Either<String, ChatMessage>> sendMessage({
    required String message,
  }) async {
    try {
      final response = await api.post(
        '/api/aiChat/send',
        data: {'message': message},
        isFromData: true,
      );
      return right(
        ChatMessage(
          role: response['role'],
          content: response['content'],
          time: DateTime.now(),
        ),
      );
    } on ServerException catch (e) {
      return left(e.errModel.message ?? 'حدث خطأ');
    }
  }
}