part of '../drift_database.dart';

class Beritas extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().nullable()();
  IntColumn get date => integer().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get img => text().nullable()();
  TextColumn get org_id => text().nullable()();
  IntColumn get view => integer().nullable()();
  TextColumn get category => text().nullable()();
  TextColumn get category_name => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <TextColumn>{id};
}

@DriftAccessor(tables: <Type>[Beritas])
class BeritaDao extends DatabaseAccessor<AppDatabase> with _$BeritaDaoMixin {
  final AppDatabase database;
  BeritaDao(this.database) : super(database);

  Future<Berita?> getBerita(String id) => (select(beritas)..where(($BeritasTable t) => t.id.equals(id))).getSingleOrNull();
  Future<List<Berita>> getAllBerita(int offset, int limit, String whereParam) {
    if(whereParam != ''){
      return
        (
            select(beritas)
              ..where(($BeritasTable t) => t.title.like('%$whereParam%'))
              ..orderBy(<OrderClauseGenerator<$BeritasTable>>[
                    ($BeritasTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)
              ])
              ..limit(limit, offset: offset)
        ).get();
    } else {
      return
        (
            select(beritas)
              ..orderBy(<OrderClauseGenerator<$BeritasTable>>[
                  ($BeritasTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)
              ])
              ..limit(limit, offset: offset)
        ).get();
    }
  }
  Stream<List<Berita>> watchAllBerita() {
    return
      (
      select(beritas)
        ..orderBy(<OrderClauseGenerator<$BeritasTable>>[
          ($BeritasTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)
        ])
      ).watch();
  }
  Future<int> insertBerita(Insertable<Berita> berita) => into(beritas).insert(berita);
  Future<bool> updateBerita(Insertable<Berita> berita) => update(beritas).replace(berita);
  Future<int> deleteBerita(Insertable<Berita> berita) => delete(beritas).delete(berita);
  Future<int> deleteAllBerita() => delete(beritas).go();
}
