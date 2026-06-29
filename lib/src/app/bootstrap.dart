import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/local/app_database.dart';
import '../data/local/workout_local_data_source.dart';
import '../data/remote/supabase_sync_service.dart';
import '../data/repositories/workout_repository.dart';
import '../features/notifications/workout_notification_service.dart';

class WorkoutLoopServices {
  const WorkoutLoopServices({
    required this.repository,
    required this.notificationService,
  });

  final WorkoutRepository repository;
  final WorkoutNotificationService notificationService;
}

Future<WorkoutLoopServices> bootstrapWorkoutLoop() async {
  const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  SupabaseClient? client;
  if (supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty) {
    await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);
    client = Supabase.instance.client;
  }

  final database = AppDatabase();
  final localDataSource = WorkoutLocalDataSource(database);
  final syncService = SupabaseSyncService(client);
  final repository = WorkoutRepository(localDataSource, syncService);
  final notifications = WorkoutNotificationService();

  await notifications.initialize();
  await repository.ensureSeeded();

  final snapshot = await repository.loadSnapshot();
  await notifications.reconcile(settings: snapshot.settings);

  return WorkoutLoopServices(
    repository: repository,
    notificationService: notifications,
  );
}
