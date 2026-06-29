import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Database? _database;

  Future<Database> get instance async {
    final existing = _database;
    if (existing != null) {
      return existing;
    }

    final path = p.join(await getDatabasesPath(), 'workout_loop.db');
    final database = await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        final batch = db.batch();

        batch.execute('''
CREATE TABLE workout_days (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  sort_order INTEGER NOT NULL
)
''');

        batch.execute('''
CREATE TABLE exercises (
  id TEXT PRIMARY KEY,
  day_id TEXT NOT NULL,
  name TEXT NOT NULL,
  sort_order INTEGER NOT NULL,
  rest_seconds INTEGER NOT NULL,
  youtube_url TEXT,
  notes TEXT,
  FOREIGN KEY(day_id) REFERENCES workout_days(id) ON DELETE CASCADE
)
''');

        batch.execute('''
CREATE TABLE exercise_sets (
  id TEXT PRIMARY KEY,
  exercise_id TEXT NOT NULL,
  sort_order INTEGER NOT NULL,
  target_reps INTEGER NOT NULL,
  weight_kg REAL NOT NULL DEFAULT 0,
  FOREIGN KEY(exercise_id) REFERENCES exercises(id) ON DELETE CASCADE
)
''');

        batch.execute('''
CREATE TABLE workout_history (
  id TEXT PRIMARY KEY,
  workout_day_id TEXT NOT NULL,
  workout_day_name TEXT NOT NULL,
  completed_at TEXT NOT NULL,
  total_sets INTEGER NOT NULL,
  total_reps INTEGER NOT NULL,
  duration_minutes INTEGER NOT NULL,
  notes TEXT
)
''');

        batch.execute('''
CREATE TABLE set_logs (
  id TEXT PRIMARY KEY,
  history_entry_id TEXT NOT NULL,
  exercise_id TEXT NOT NULL,
  exercise_name TEXT NOT NULL,
  set_order INTEGER NOT NULL,
  reps INTEGER NOT NULL,
  weight_kg REAL NOT NULL,
  FOREIGN KEY(history_entry_id) REFERENCES workout_history(id) ON DELETE CASCADE
)
''');

        batch.execute('''
CREATE TABLE user_settings (
  id TEXT PRIMARY KEY,
  morning_reminder_enabled INTEGER NOT NULL,
  night_reminder_enabled INTEGER NOT NULL,
  morning_hour INTEGER NOT NULL,
  morning_minute INTEGER NOT NULL,
  night_hour INTEGER NOT NULL,
  night_minute INTEGER NOT NULL,
  default_rest_seconds INTEGER NOT NULL
)
''');

        batch.execute('''
CREATE TABLE app_meta (
  key TEXT PRIMARY KEY,
  value TEXT
)
''');

        await batch.commit(noResult: true);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          final batch = db.batch();
          batch.execute(
            'ALTER TABLE exercises ADD COLUMN youtube_url TEXT',
          );
          batch.execute(
            'ALTER TABLE exercises ADD COLUMN notes TEXT',
          );
          batch.execute(
            'ALTER TABLE exercise_sets ADD COLUMN weight_kg REAL NOT NULL DEFAULT 0',
          );
          batch.execute(
            'ALTER TABLE workout_history ADD COLUMN notes TEXT',
          );
          batch.execute('''
CREATE TABLE set_logs (
  id TEXT PRIMARY KEY,
  history_entry_id TEXT NOT NULL,
  exercise_id TEXT NOT NULL,
  exercise_name TEXT NOT NULL,
  set_order INTEGER NOT NULL,
  reps INTEGER NOT NULL,
  weight_kg REAL NOT NULL,
  FOREIGN KEY(history_entry_id) REFERENCES workout_history(id) ON DELETE CASCADE
)
''');
          await batch.commit(noResult: true);
        }
      },
    );
    _database = database;
    return database;
  }
}
