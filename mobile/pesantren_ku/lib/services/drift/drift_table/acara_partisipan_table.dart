part of '../drift_database.dart';

class AcaraPartisipans extends Table {
  TextColumn get id => text()();
  TextColumn get event_id => text().nullable()();
  TextColumn get event_name => text().nullable()();
  TextColumn get org_id => text().nullable()();
  TextColumn get participant_id => text().nullable()();
  TextColumn get participant_name => text().nullable()();
  IntColumn get status => integer().nullable()();
  IntColumn get date => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <TextColumn>{id};
}

@DriftAccessor(tables: <Type>[AcaraPartisipans])
class AcaraPartisipanDao extends DatabaseAccessor<AppDatabase> with _$AcaraPartisipanDaoMixin {
  final AppDatabase database;
  AcaraPartisipanDao(this.database) : super(database);

  Future<AcaraPartisipan?> getAcaraPartisipan(String id) => (select(acaraPartisipans)..where(($AcaraPartisipansTable t) => t.id.equals(id))).getSingleOrNull();
  Future<List<AcaraPartisipan>> getAllAcaraPartisipan(int offset, int limit, String whereParam) {
    if(whereParam != ''){
      return
        (
          select(acaraPartisipans)
            ..where(($AcaraPartisipansTable t) => t.event_name.like('%$whereParam%'))
            ..orderBy(<OrderClauseGenerator<$AcaraPartisipansTable>>[
              ($AcaraPartisipansTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
            ])
            ..limit(limit, offset: offset)
        ).get();
    } else {
      return
        (
            select(acaraPartisipans)
              ..orderBy(<OrderClauseGenerator<$AcaraPartisipansTable>>[
                  ($AcaraPartisipansTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
              ])
              ..limit(limit, offset: offset)
        ).get();
    }
  }
  Stream<List<AcaraPartisipan>> watchAllAcaraPartisipan() {
    return
      (
      select(acaraPartisipans)
        ..orderBy(<OrderClauseGenerator<$AcaraPartisipansTable>>[
          ($AcaraPartisipansTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
        ])
      ).watch();
  }
  Stream<List<AcaraPartisipan>> watchAllAcaraPartisipanByAcaraId(String id) {
    return
      (
          select(acaraPartisipans)
            ..where(($AcaraPartisipansTable t) => t.event_id.equals(id))
            ..orderBy(<OrderClauseGenerator<$AcaraPartisipansTable>>[
              ($AcaraPartisipansTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
            ])
      ).watch();
  }
  Future<int> insertAcaraPartisipan(Insertable<AcaraPartisipan> acaraPartisipan) => into(acaraPartisipans).insert(acaraPartisipan);
  Future<bool> updateAcaraPartisipan(Insertable<AcaraPartisipan> acaraPartisipan) => update(acaraPartisipans).replace(acaraPartisipan);
  Future<int> deleteAcaraPartisipan(Insertable<AcaraPartisipan> acaraPartisipan) => delete(acaraPartisipans).delete(acaraPartisipan);
  Future<int> deleteAllAcaraPartisipan() => delete(acaraPartisipans).go();
}
