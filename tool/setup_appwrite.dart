import 'package:dart_appwrite/dart_appwrite.dart';

void main(List<String> args) async {
  if (args.length < 3) {
    print(
      'Usage: dart tool/setup_appwrite.dart <endpoint> <project_id> <api_key>',
    );
    return;
  }

  final endpoint = args[0];
  final projectId = args[1];
  final apiKey = args[2];

  final client = Client()
      .setEndpoint(endpoint)
      .setProject(projectId)
      .setKey(apiKey);

  final databases = Databases(client);
  final storage = Storage(client);

  const databaseId = 'hibly-db';

  print('🚀 Starting Appwrite Setup...');

  // 1. Create Database
  try {
    await databases.get(databaseId: databaseId);
    print('✅ Database "$databaseId" already exists.');
  } catch (e) {
    try {
      await databases.create(databaseId: databaseId, name: 'Hibly Database');
      print('✅ Created Database "$databaseId".');
    } catch (e) {
      print('❌ Failed to create database: $e');
      return;
    }
  }

  // 2. Create Collections
  await _createCollection(databases, databaseId, 'users', 'Users');
  await _createCollection(databases, databaseId, 'habits', 'Habits');
  await _createCollection(
    databases,
    databaseId,
    'habit_entries',
    'Habit Entries',
  );
  await _createCollection(databases, databaseId, 'groups', 'Groups');
  await _createCollection(databases, databaseId, 'messages', 'Messages');

  // 3. Create Attributes
  // Users
  await _createStringAttribute(
    databases,
    databaseId,
    'users',
    'email',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'users',
    'name',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'users',
    'avatarUrl',
    1024,
    required: false,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'users',
    'interests',
    255,
    required: false,
    array: true,
  );

  // Habits
  await _createStringAttribute(
    databases,
    databaseId,
    'habits',
    'userId',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'habits',
    'title',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'habits',
    'description',
    1024,
    required: false,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'habits',
    'frequency',
    255,
    required: true,
  ); // daily, weekly
  await _createStringAttribute(
    databases,
    databaseId,
    'habits',
    'timeOfDay',
    255,
    required: false,
  );
  await _createIntegerAttribute(
    databases,
    databaseId,
    'habits',
    'targetDays',
    required: false,
  ); // e.g., 5 times a week
  await _createStringAttribute(
    databases,
    databaseId,
    'habits',
    'color',
    50,
    required: false,
  );
  await _createBooleanAttribute(
    databases,
    databaseId,
    'habits',
    'reminder',
    required: true,
    xdefault: false,
  );

  // Habit Entries
  await _createStringAttribute(
    databases,
    databaseId,
    'habit_entries',
    'habitId',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'habit_entries',
    'userId',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'habit_entries',
    'date',
    50,
    required: true,
  ); // ISO date string YYYY-MM-DD
  await _createStringAttribute(
    databases,
    databaseId,
    'habit_entries',
    'status',
    50,
    required: true,
  ); // completed, skipped

  // Groups
  await _createStringAttribute(
    databases,
    databaseId,
    'groups',
    'name',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'groups',
    'description',
    1024,
    required: false,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'groups',
    'ownerId',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'groups',
    'memberIds',
    255,
    required: true,
    array: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'groups',
    'habitType',
    255,
    required: false,
  ); // e.g., "Running"

  // Messages (Group Chat)
  await _createStringAttribute(
    databases,
    databaseId,
    'messages',
    'groupId',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'messages',
    'senderId',
    255,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'messages',
    'content',
    5000,
    required: true,
  );
  await _createStringAttribute(
    databases,
    databaseId,
    'messages',
    'type',
    50,
    required: true,
    xdefault: 'text',
  ); // text, image

  // 4. Create Storage Bucket
  const bucketId = 'hibly-storage';
  try {
    await storage.getBucket(bucketId: bucketId);
    print('✅ Storage Bucket "$bucketId" already exists.');
  } catch (e) {
    try {
      await storage.createBucket(
        bucketId: bucketId,
        name: 'Hibly Storage',
        fileSecurity: false, // Public for now, or manage permissions later
        permissions: [
          Permission.read(Role.any()), // Public read
          Permission.write(Role.users()), // Authenticated write
        ],
      );
      print('✅ Created Storage Bucket "$bucketId".');
    } catch (e) {
      print(
        '⚠️ Failed to create bucket (might need different permissions): $e',
      );
    }
  }

  print('🎉 Appwrite Setup Complete!');
}

Future<void> _createCollection(
  Databases databases,
  String dbId,
  String collId,
  String name,
) async {
  try {
    await databases.getCollection(databaseId: dbId, collectionId: collId);
    print('✅ Collection "$collId" already exists.');
  } catch (e) {
    try {
      await databases.createCollection(
        databaseId: dbId,
        collectionId: collId,
        name: name,
        permissions: [
          Permission.read(Role.any()),
          Permission.write(Role.users()),
        ],
      );
      print('✅ Created Collection "$collId".');
    } catch (e) {
      print('❌ Failed to create collection "$collId": $e');
    }
  }
}

Future<void> _createStringAttribute(
  Databases databases,
  String dbId,
  String collId,
  String key,
  int size, {
  required bool required,
  bool array = false,
  String? xdefault,
}) async {
  try {
    await databases.createStringAttribute(
      databaseId: dbId,
      collectionId: collId,
      key: key,
      size: size,
      xrequired: required,
      array: array,
      xdefault: xdefault,
    );
    print('   + Attribute "$key" (string) created.');
  } catch (e) {
    // print('   - Attribute "$key" might already exist or failed: $e');
  }
}

Future<void> _createIntegerAttribute(
  Databases databases,
  String dbId,
  String collId,
  String key, {
  required bool required,
  bool array = false,
  int? xdefault,
}) async {
  try {
    await databases.createIntegerAttribute(
      databaseId: dbId,
      collectionId: collId,
      key: key,
      xrequired: required,
      array: array,
      xdefault: xdefault,
    );
    print('   + Attribute "$key" (int) created.');
  } catch (e) {
    // print('   - Attribute "$key" might already exist.');
  }
}

Future<void> _createBooleanAttribute(
  Databases databases,
  String dbId,
  String collId,
  String key, {
  required bool required,
  bool array = false,
  bool? xdefault,
}) async {
  try {
    await databases.createBooleanAttribute(
      databaseId: dbId,
      collectionId: collId,
      key: key,
      xrequired: required,
      array: array,
      xdefault: xdefault,
    );
    print('   + Attribute "$key" (bool) created.');
  } catch (e) {
    // print('   - Attribute "$key" might already exist.');
  }
}
