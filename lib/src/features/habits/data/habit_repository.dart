import 'package:appwrite/appwrite.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hibly/src/core/constants/app_constants.dart';
import 'package:hibly/src/core/services/appwrite_service.dart';
import 'package:hibly/src/features/habits/domain/habit_models.dart';

final habitRepositoryProvider = Provider<HabitRepository>((ref) {
  final appwriteService = ref.watch(appwriteServiceProvider);
  return HabitRepository(appwriteService);
});

class HabitRepository {
  final AppwriteService _appwriteService;

  HabitRepository(this._appwriteService);

  Future<List<HabitModel>> getHabits(String userId) async {
    try {
      final response = await _appwriteService.databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.habitsCollection,
        queries: [
          Query.equal('userId', userId),
          Query.orderDesc('\$createdAt'),
        ],
      );
      return response.documents
          .map((doc) => HabitModel.fromJson(doc.data))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch habits: $e');
    }
  }

  Future<HabitModel> createHabit(HabitModel habit) async {
    try {
      final response = await _appwriteService.databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.habitsCollection,
        documentId: ID.unique(),
        data: habit.toJson(),
      );
      return HabitModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create habit: $e');
    }
  }

  Future<void> deleteHabit(String habitId) async {
    try {
      await _appwriteService.databases.deleteDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.habitsCollection,
        documentId: habitId,
      );
    } catch (e) {
      throw Exception('Failed to delete habit: $e');
    }
  }

  Future<List<HabitEntryModel>> getHabitEntries(
    String userId,
    String date,
  ) async {
    try {
      final response = await _appwriteService.databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.habitEntriesCollection,
        queries: [Query.equal('userId', userId), Query.equal('date', date)],
      );
      return response.documents
          .map((doc) => HabitEntryModel.fromJson(doc.data))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch habit entries: $e');
    }
  }

  // Fetch all entries for a specific habit (for stats)
  Future<List<HabitEntryModel>> getEntriesForHabit(String habitId) async {
    try {
      final response = await _appwriteService.databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.habitEntriesCollection,
        queries: [
          Query.equal('habitId', habitId),
          Query.orderDesc('date'),
          Query.limit(365), // Get last year of data
        ],
      );
      return response.documents
          .map((doc) => HabitEntryModel.fromJson(doc.data))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch habit entries: $e');
    }
  }

  Future<HabitEntryModel> createHabitEntry(HabitEntryModel entry) async {
    try {
      final response = await _appwriteService.databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.habitEntriesCollection,
        documentId: ID.unique(),
        data: entry.toJson(),
      );
      return HabitEntryModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create habit entry: $e');
    }
  }

  Future<void> deleteHabitEntry(String entryId) async {
    try {
      await _appwriteService.databases.deleteDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.habitEntriesCollection,
        documentId: entryId,
      );
    } catch (e) {
      throw Exception('Failed to delete habit entry: $e');
    }
  }
}
