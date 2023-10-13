import 'package:drift/drift.dart';
import 'package:drift_sqflite/drift_sqflite.dart';
part 'drift_table/acara_partisipan_table.dart';
part 'drift_table/acara_table.dart';
part 'drift_table/berita_table.dart';
part 'drift_database.g.dart';

@DriftDatabase(
  tables: <Type>[
    Acaras,
    Beritas,
    AcaraPartisipans,
  ],
  daos: <Type>[
    AcaraDao,
    BeritaDao,
    AcaraPartisipanDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(
    SqfliteQueryExecutor.inDatabaseFolder(
      path: 'db.sqlite',
      logStatements: true,
    ),
  );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (Migrator migrator, int from, int to) async {
      // if(from == 1){
      //   migrator.createTable(acaras);
      // }
      // if(from == 2){
      //   migrator.addColumn(acaras, GeneratedColumn<String>('desc', 'acaras', true, type: DriftSqlType.string));
      // }
    },
    onCreate: (Migrator m) {
      return m.createAll();
    },
  );
}
