import 'package:appwrite/appwrite.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hibly/src/core/constants/app_constants.dart';
import 'package:hibly/src/core/services/appwrite_service.dart';
import 'package:hibly/src/features/groups/domain/group_models.dart';

final groupRepositoryProvider = Provider<GroupRepository>((ref) {
  final appwriteService = ref.watch(appwriteServiceProvider);
  return GroupRepository(appwriteService);
});

class GroupRepository {
  final AppwriteService _appwriteService;

  GroupRepository(this._appwriteService);

  Future<List<GroupModel>> getGroups(String userId) async {
    try {
      // Fetch groups where user is a member
      // Note: Appwrite array queries can be tricky.
      // Ideally, we'd query where 'memberIds' contains userId.
      // For now, we might need to fetch all and filter client-side if array contains query isn't perfect,
      // or use Appwrite's array search if configured.
      // Assuming 'memberIds' is an array attribute.

      final response = await _appwriteService.databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.groupsCollection,
        queries: [
          Query.search('memberIds', userId), // Search within array
          Query.orderDesc('\$createdAt'),
        ],
      );
      return response.documents
          .map((doc) => GroupModel.fromJson(doc.data))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch groups: $e');
    }
  }

  Future<GroupModel> createGroup(GroupModel group) async {
    try {
      final response = await _appwriteService.databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.groupsCollection,
        documentId: ID.unique(),
        data: group.toJson(),
      );
      return GroupModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create group: $e');
    }
  }

  Future<List<MessageModel>> getMessages(String groupId) async {
    try {
      final response = await _appwriteService.databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.messagesCollection,
        queries: [
          Query.equal('groupId', groupId),
          Query.orderDesc('\$createdAt'),
          Query.limit(50),
        ],
      );
      return response.documents
          .map((doc) => MessageModel.fromJson(doc.data))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch messages: $e');
    }
  }

  Future<MessageModel> sendMessage(MessageModel message) async {
    try {
      final response = await _appwriteService.databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.messagesCollection,
        documentId: ID.unique(),
        data: message.toJson(),
      );
      return MessageModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to send message: $e');
    }
  }

  // Realtime subscription for messages
  Stream<RealtimeMessage> subscribeToMessages(String groupId) {
    return _appwriteService.realtime.subscribe([
      'databases.${AppConstants.databaseId}.collections.${AppConstants.messagesCollection}.documents',
    ]).stream;
  }
}
