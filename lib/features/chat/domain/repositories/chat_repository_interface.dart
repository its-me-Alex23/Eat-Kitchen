import 'package:eat_kitchen/api/api_client.dart';
import 'package:eat_kitchen/helper/user_type.dart';
import 'package:eat_kitchen/interface/repository_interface.dart';

abstract class ChatRepositoryInterface implements RepositoryInterface {
  Future<dynamic> getConversationList(int offset);
  Future<dynamic> searchConversationList(String name);
  Future<dynamic> getMessages(
      int offset, int? userId, UserType userType, int? conversationID);
  Future<dynamic> sendMessage(String message, List<MultipartBody> images,
      int? conversationId, int? userId, UserType userType);
}
