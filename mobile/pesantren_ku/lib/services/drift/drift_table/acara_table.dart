part of '../drift_database.dart';

class Acaras extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().nullable()();
  IntColumn get date => integer().nullable()();
  IntColumn get end_date => integer().nullable()();
  TextColumn get desc => text().nullable()();
  TextColumn get place => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get img => text().nullable()();
  TextColumn get org_id => text().nullable()();
  IntColumn get joined_participant => integer().nullable()();
  IntColumn get maximun_participant => integer().nullable()();
  IntColumn get type => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <TextColumn>{id};
}

@DriftAccessor(tables: <Type>[Acaras])
class AcaraDao extends DatabaseAccessor<AppDatabase> with _$AcaraDaoMixin {
  final AppDatabase database;
  AcaraDao(this.database) : super(database);

  Future<Acara?> getAcara(String id) => (select(acaras)..where(($AcarasTable t) => t.id.equals(id))).getSingleOrNull();
  Future<List<Acara>> getAllAcara(int offset, int limit, String whereParam) {
    if(whereParam != ''){
      return
        (
          select(acaras)
            ..where(($AcarasTable t) => t.title.like('%$whereParam%'))
            ..orderBy(<OrderClauseGenerator<$AcarasTable>>[
              ($AcarasTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)
            ])
            ..limit(limit, offset: offset)
        ).get();
    } else {
      return
        (
            select(acaras)
              ..orderBy(<OrderClauseGenerator<$AcarasTable>>[
                  ($AcarasTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)
              ])
              ..limit(limit, offset: offset)
        ).get();
    }
  }
  Stream<List<Acara>> watchAllAcara() {
    return
      (
      select(acaras)
        ..orderBy(<OrderClauseGenerator<$AcarasTable>>[
          ($AcarasTable t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)
        ])
      ).watch();
  }
  Future<int> insertAcara(Insertable<Acara> acara) => into(acaras).insert(acara);
  Future<bool> updateAcara(Insertable<Acara> acara) => update(acaras).replace(acara);
  Future<int> deleteAcara(Insertable<Acara> acara) => delete(acaras).delete(acara);
  Future<int> deleteAllAcara() => delete(acaras).go();
}
