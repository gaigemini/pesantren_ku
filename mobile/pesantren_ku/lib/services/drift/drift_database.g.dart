// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drift_database.dart';

// ignore_for_file: type=lint
class $AcarasTable extends Acaras with TableInfo<$AcarasTable, Acara> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcarasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<int> date = GeneratedColumn<int>(
      'date', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _end_dateMeta =
      const VerificationMeta('end_date');
  @override
  late final GeneratedColumn<int> end_date = GeneratedColumn<int>(
      'end_date', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _descMeta = const VerificationMeta('desc');
  @override
  late final GeneratedColumn<String> desc = GeneratedColumn<String>(
      'desc', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _placeMeta = const VerificationMeta('place');
  @override
  late final GeneratedColumn<String> place = GeneratedColumn<String>(
      'place', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _imgMeta = const VerificationMeta('img');
  @override
  late final GeneratedColumn<String> img = GeneratedColumn<String>(
      'img', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _org_idMeta = const VerificationMeta('org_id');
  @override
  late final GeneratedColumn<String> org_id = GeneratedColumn<String>(
      'org_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _joined_participantMeta =
      const VerificationMeta('joined_participant');
  @override
  late final GeneratedColumn<int> joined_participant = GeneratedColumn<int>(
      'joined_participant', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _maximun_participantMeta =
      const VerificationMeta('maximun_participant');
  @override
  late final GeneratedColumn<int> maximun_participant = GeneratedColumn<int>(
      'maximun_participant', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
      'type', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        date,
        end_date,
        desc,
        place,
        address,
        img,
        org_id,
        joined_participant,
        maximun_participant,
        type
      ];
  @override
  String get aliasedName => _alias ?? 'acaras';
  @override
  String get actualTableName => 'acaras';
  @override
  VerificationContext validateIntegrity(Insertable<Acara> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    }
    if (data.containsKey('end_date')) {
      context.handle(_end_dateMeta,
          end_date.isAcceptableOrUnknown(data['end_date']!, _end_dateMeta));
    }
    if (data.containsKey('desc')) {
      context.handle(
          _descMeta, desc.isAcceptableOrUnknown(data['desc']!, _descMeta));
    }
    if (data.containsKey('place')) {
      context.handle(
          _placeMeta, place.isAcceptableOrUnknown(data['place']!, _placeMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('img')) {
      context.handle(
          _imgMeta, img.isAcceptableOrUnknown(data['img']!, _imgMeta));
    }
    if (data.containsKey('org_id')) {
      context.handle(_org_idMeta,
          org_id.isAcceptableOrUnknown(data['org_id']!, _org_idMeta));
    }
    if (data.containsKey('joined_participant')) {
      context.handle(
          _joined_participantMeta,
          joined_participant.isAcceptableOrUnknown(
              data['joined_participant']!, _joined_participantMeta));
    }
    if (data.containsKey('maximun_participant')) {
      context.handle(
          _maximun_participantMeta,
          maximun_participant.isAcceptableOrUnknown(
              data['maximun_participant']!, _maximun_participantMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Acara map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Acara(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title']),
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}date']),
      end_date: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}end_date']),
      desc: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}desc']),
      place: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}place']),
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      img: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}img']),
      org_id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}org_id']),
      joined_participant: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}joined_participant']),
      maximun_participant: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}maximun_participant']),
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}type']),
    );
  }

  @override
  $AcarasTable createAlias(String alias) {
    return $AcarasTable(attachedDatabase, alias);
  }
}

class Acara extends DataClass implements Insertable<Acara> {
  final String id;
  final String? title;
  final int? date;
  final int? end_date;
  final String? desc;
  final String? place;
  final String? address;
  final String? img;
  final String? org_id;
  final int? joined_participant;
  final int? maximun_participant;
  final int? type;
  const Acara(
      {required this.id,
      this.title,
      this.date,
      this.end_date,
      this.desc,
      this.place,
      this.address,
      this.img,
      this.org_id,
      this.joined_participant,
      this.maximun_participant,
      this.type});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<int>(date);
    }
    if (!nullToAbsent || end_date != null) {
      map['end_date'] = Variable<int>(end_date);
    }
    if (!nullToAbsent || desc != null) {
      map['desc'] = Variable<String>(desc);
    }
    if (!nullToAbsent || place != null) {
      map['place'] = Variable<String>(place);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || img != null) {
      map['img'] = Variable<String>(img);
    }
    if (!nullToAbsent || org_id != null) {
      map['org_id'] = Variable<String>(org_id);
    }
    if (!nullToAbsent || joined_participant != null) {
      map['joined_participant'] = Variable<int>(joined_participant);
    }
    if (!nullToAbsent || maximun_participant != null) {
      map['maximun_participant'] = Variable<int>(maximun_participant);
    }
    if (!nullToAbsent || type != null) {
      map['type'] = Variable<int>(type);
    }
    return map;
  }

  AcarasCompanion toCompanion(bool nullToAbsent) {
    return AcarasCompanion(
      id: Value(id),
      title:
          title == null && nullToAbsent ? const Value.absent() : Value(title),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      end_date: end_date == null && nullToAbsent
          ? const Value.absent()
          : Value(end_date),
      desc: desc == null && nullToAbsent ? const Value.absent() : Value(desc),
      place:
          place == null && nullToAbsent ? const Value.absent() : Value(place),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      img: img == null && nullToAbsent ? const Value.absent() : Value(img),
      org_id:
          org_id == null && nullToAbsent ? const Value.absent() : Value(org_id),
      joined_participant: joined_participant == null && nullToAbsent
          ? const Value.absent()
          : Value(joined_participant),
      maximun_participant: maximun_participant == null && nullToAbsent
          ? const Value.absent()
          : Value(maximun_participant),
      type: type == null && nullToAbsent ? const Value.absent() : Value(type),
    );
  }

  factory Acara.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Acara(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String?>(json['title']),
      date: serializer.fromJson<int?>(json['date']),
      end_date: serializer.fromJson<int?>(json['end_date']),
      desc: serializer.fromJson<String?>(json['desc']),
      place: serializer.fromJson<String?>(json['place']),
      address: serializer.fromJson<String?>(json['address']),
      img: serializer.fromJson<String?>(json['img']),
      org_id: serializer.fromJson<String?>(json['org_id']),
      joined_participant: serializer.fromJson<int?>(json['joined_participant']),
      maximun_participant:
          serializer.fromJson<int?>(json['maximun_participant']),
      type: serializer.fromJson<int?>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String?>(title),
      'date': serializer.toJson<int?>(date),
      'end_date': serializer.toJson<int?>(end_date),
      'desc': serializer.toJson<String?>(desc),
      'place': serializer.toJson<String?>(place),
      'address': serializer.toJson<String?>(address),
      'img': serializer.toJson<String?>(img),
      'org_id': serializer.toJson<String?>(org_id),
      'joined_participant': serializer.toJson<int?>(joined_participant),
      'maximun_participant': serializer.toJson<int?>(maximun_participant),
      'type': serializer.toJson<int?>(type),
    };
  }

  Acara copyWith(
          {String? id,
          Value<String?> title = const Value.absent(),
          Value<int?> date = const Value.absent(),
          Value<int?> end_date = const Value.absent(),
          Value<String?> desc = const Value.absent(),
          Value<String?> place = const Value.absent(),
          Value<String?> address = const Value.absent(),
          Value<String?> img = const Value.absent(),
          Value<String?> org_id = const Value.absent(),
          Value<int?> joined_participant = const Value.absent(),
          Value<int?> maximun_participant = const Value.absent(),
          Value<int?> type = const Value.absent()}) =>
      Acara(
        id: id ?? this.id,
        title: title.present ? title.value : this.title,
        date: date.present ? date.value : this.date,
        end_date: end_date.present ? end_date.value : this.end_date,
        desc: desc.present ? desc.value : this.desc,
        place: place.present ? place.value : this.place,
        address: address.present ? address.value : this.address,
        img: img.present ? img.value : this.img,
        org_id: org_id.present ? org_id.value : this.org_id,
        joined_participant: joined_participant.present
            ? joined_participant.value
            : this.joined_participant,
        maximun_participant: maximun_participant.present
            ? maximun_participant.value
            : this.maximun_participant,
        type: type.present ? type.value : this.type,
      );
  @override
  String toString() {
    return (StringBuffer('Acara(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('end_date: $end_date, ')
          ..write('desc: $desc, ')
          ..write('place: $place, ')
          ..write('address: $address, ')
          ..write('img: $img, ')
          ..write('org_id: $org_id, ')
          ..write('joined_participant: $joined_participant, ')
          ..write('maximun_participant: $maximun_participant, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, date, end_date, desc, place,
      address, img, org_id, joined_participant, maximun_participant, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Acara &&
          other.id == this.id &&
          other.title == this.title &&
          other.date == this.date &&
          other.end_date == this.end_date &&
          other.desc == this.desc &&
          other.place == this.place &&
          other.address == this.address &&
          other.img == this.img &&
          other.org_id == this.org_id &&
          other.joined_participant == this.joined_participant &&
          other.maximun_participant == this.maximun_participant &&
          other.type == this.type);
}

class AcarasCompanion extends UpdateCompanion<Acara> {
  final Value<String> id;
  final Value<String?> title;
  final Value<int?> date;
  final Value<int?> end_date;
  final Value<String?> desc;
  final Value<String?> place;
  final Value<String?> address;
  final Value<String?> img;
  final Value<String?> org_id;
  final Value<int?> joined_participant;
  final Value<int?> maximun_participant;
  final Value<int?> type;
  final Value<int> rowid;
  const AcarasCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.date = const Value.absent(),
    this.end_date = const Value.absent(),
    this.desc = const Value.absent(),
    this.place = const Value.absent(),
    this.address = const Value.absent(),
    this.img = const Value.absent(),
    this.org_id = const Value.absent(),
    this.joined_participant = const Value.absent(),
    this.maximun_participant = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcarasCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    this.date = const Value.absent(),
    this.end_date = const Value.absent(),
    this.desc = const Value.absent(),
    this.place = const Value.absent(),
    this.address = const Value.absent(),
    this.img = const Value.absent(),
    this.org_id = const Value.absent(),
    this.joined_participant = const Value.absent(),
    this.maximun_participant = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<Acara> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? date,
    Expression<int>? end_date,
    Expression<String>? desc,
    Expression<String>? place,
    Expression<String>? address,
    Expression<String>? img,
    Expression<String>? org_id,
    Expression<int>? joined_participant,
    Expression<int>? maximun_participant,
    Expression<int>? type,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (date != null) 'date': date,
      if (end_date != null) 'end_date': end_date,
      if (desc != null) 'desc': desc,
      if (place != null) 'place': place,
      if (address != null) 'address': address,
      if (img != null) 'img': img,
      if (org_id != null) 'org_id': org_id,
      if (joined_participant != null) 'joined_participant': joined_participant,
      if (maximun_participant != null)
        'maximun_participant': maximun_participant,
      if (type != null) 'type': type,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcarasCompanion copyWith(
      {Value<String>? id,
      Value<String?>? title,
      Value<int?>? date,
      Value<int?>? end_date,
      Value<String?>? desc,
      Value<String?>? place,
      Value<String?>? address,
      Value<String?>? img,
      Value<String?>? org_id,
      Value<int?>? joined_participant,
      Value<int?>? maximun_participant,
      Value<int?>? type,
      Value<int>? rowid}) {
    return AcarasCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      end_date: end_date ?? this.end_date,
      desc: desc ?? this.desc,
      place: place ?? this.place,
      address: address ?? this.address,
      img: img ?? this.img,
      org_id: org_id ?? this.org_id,
      joined_participant: joined_participant ?? this.joined_participant,
      maximun_participant: maximun_participant ?? this.maximun_participant,
      type: type ?? this.type,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (date.present) {
      map['date'] = Variable<int>(date.value);
    }
    if (end_date.present) {
      map['end_date'] = Variable<int>(end_date.value);
    }
    if (desc.present) {
      map['desc'] = Variable<String>(desc.value);
    }
    if (place.present) {
      map['place'] = Variable<String>(place.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (img.present) {
      map['img'] = Variable<String>(img.value);
    }
    if (org_id.present) {
      map['org_id'] = Variable<String>(org_id.value);
    }
    if (joined_participant.present) {
      map['joined_participant'] = Variable<int>(joined_participant.value);
    }
    if (maximun_participant.present) {
      map['maximun_participant'] = Variable<int>(maximun_participant.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcarasCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('end_date: $end_date, ')
          ..write('desc: $desc, ')
          ..write('place: $place, ')
          ..write('address: $address, ')
          ..write('img: $img, ')
          ..write('org_id: $org_id, ')
          ..write('joined_participant: $joined_participant, ')
          ..write('maximun_participant: $maximun_participant, ')
          ..write('type: $type, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BeritasTable extends Beritas with TableInfo<$BeritasTable, Berita> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BeritasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<int> date = GeneratedColumn<int>(
      'date', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _imgMeta = const VerificationMeta('img');
  @override
  late final GeneratedColumn<String> img = GeneratedColumn<String>(
      'img', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _org_idMeta = const VerificationMeta('org_id');
  @override
  late final GeneratedColumn<String> org_id = GeneratedColumn<String>(
      'org_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _viewMeta = const VerificationMeta('view');
  @override
  late final GeneratedColumn<int> view = GeneratedColumn<int>(
      'view', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _category_nameMeta =
      const VerificationMeta('category_name');
  @override
  late final GeneratedColumn<String> category_name = GeneratedColumn<String>(
      'category_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        date,
        description,
        img,
        org_id,
        view,
        category,
        category_name
      ];
  @override
  String get aliasedName => _alias ?? 'beritas';
  @override
  String get actualTableName => 'beritas';
  @override
  VerificationContext validateIntegrity(Insertable<Berita> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('img')) {
      context.handle(
          _imgMeta, img.isAcceptableOrUnknown(data['img']!, _imgMeta));
    }
    if (data.containsKey('org_id')) {
      context.handle(_org_idMeta,
          org_id.isAcceptableOrUnknown(data['org_id']!, _org_idMeta));
    }
    if (data.containsKey('view')) {
      context.handle(
          _viewMeta, view.isAcceptableOrUnknown(data['view']!, _viewMeta));
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    }
    if (data.containsKey('category_name')) {
      context.handle(
          _category_nameMeta,
          category_name.isAcceptableOrUnknown(
              data['category_name']!, _category_nameMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Berita map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Berita(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title']),
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}date']),
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      img: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}img']),
      org_id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}org_id']),
      view: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}view']),
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category']),
      category_name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category_name']),
    );
  }

  @override
  $BeritasTable createAlias(String alias) {
    return $BeritasTable(attachedDatabase, alias);
  }
}

class Berita extends DataClass implements Insertable<Berita> {
  final String id;
  final String? title;
  final int? date;
  final String? description;
  final String? img;
  final String? org_id;
  final int? view;
  final String? category;
  final String? category_name;
  const Berita(
      {required this.id,
      this.title,
      this.date,
      this.description,
      this.img,
      this.org_id,
      this.view,
      this.category,
      this.category_name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<int>(date);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || img != null) {
      map['img'] = Variable<String>(img);
    }
    if (!nullToAbsent || org_id != null) {
      map['org_id'] = Variable<String>(org_id);
    }
    if (!nullToAbsent || view != null) {
      map['view'] = Variable<int>(view);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || category_name != null) {
      map['category_name'] = Variable<String>(category_name);
    }
    return map;
  }

  BeritasCompanion toCompanion(bool nullToAbsent) {
    return BeritasCompanion(
      id: Value(id),
      title:
          title == null && nullToAbsent ? const Value.absent() : Value(title),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      img: img == null && nullToAbsent ? const Value.absent() : Value(img),
      org_id:
          org_id == null && nullToAbsent ? const Value.absent() : Value(org_id),
      view: view == null && nullToAbsent ? const Value.absent() : Value(view),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      category_name: category_name == null && nullToAbsent
          ? const Value.absent()
          : Value(category_name),
    );
  }

  factory Berita.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Berita(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String?>(json['title']),
      date: serializer.fromJson<int?>(json['date']),
      description: serializer.fromJson<String?>(json['description']),
      img: serializer.fromJson<String?>(json['img']),
      org_id: serializer.fromJson<String?>(json['org_id']),
      view: serializer.fromJson<int?>(json['view']),
      category: serializer.fromJson<String?>(json['category']),
      category_name: serializer.fromJson<String?>(json['category_name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String?>(title),
      'date': serializer.toJson<int?>(date),
      'description': serializer.toJson<String?>(description),
      'img': serializer.toJson<String?>(img),
      'org_id': serializer.toJson<String?>(org_id),
      'view': serializer.toJson<int?>(view),
      'category': serializer.toJson<String?>(category),
      'category_name': serializer.toJson<String?>(category_name),
    };
  }

  Berita copyWith(
          {String? id,
          Value<String?> title = const Value.absent(),
          Value<int?> date = const Value.absent(),
          Value<String?> description = const Value.absent(),
          Value<String?> img = const Value.absent(),
          Value<String?> org_id = const Value.absent(),
          Value<int?> view = const Value.absent(),
          Value<String?> category = const Value.absent(),
          Value<String?> category_name = const Value.absent()}) =>
      Berita(
        id: id ?? this.id,
        title: title.present ? title.value : this.title,
        date: date.present ? date.value : this.date,
        description: description.present ? description.value : this.description,
        img: img.present ? img.value : this.img,
        org_id: org_id.present ? org_id.value : this.org_id,
        view: view.present ? view.value : this.view,
        category: category.present ? category.value : this.category,
        category_name:
            category_name.present ? category_name.value : this.category_name,
      );
  @override
  String toString() {
    return (StringBuffer('Berita(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('description: $description, ')
          ..write('img: $img, ')
          ..write('org_id: $org_id, ')
          ..write('view: $view, ')
          ..write('category: $category, ')
          ..write('category_name: $category_name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, title, date, description, img, org_id, view, category, category_name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Berita &&
          other.id == this.id &&
          other.title == this.title &&
          other.date == this.date &&
          other.description == this.description &&
          other.img == this.img &&
          other.org_id == this.org_id &&
          other.view == this.view &&
          other.category == this.category &&
          other.category_name == this.category_name);
}

class BeritasCompanion extends UpdateCompanion<Berita> {
  final Value<String> id;
  final Value<String?> title;
  final Value<int?> date;
  final Value<String?> description;
  final Value<String?> img;
  final Value<String?> org_id;
  final Value<int?> view;
  final Value<String?> category;
  final Value<String?> category_name;
  final Value<int> rowid;
  const BeritasCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.date = const Value.absent(),
    this.description = const Value.absent(),
    this.img = const Value.absent(),
    this.org_id = const Value.absent(),
    this.view = const Value.absent(),
    this.category = const Value.absent(),
    this.category_name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BeritasCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    this.date = const Value.absent(),
    this.description = const Value.absent(),
    this.img = const Value.absent(),
    this.org_id = const Value.absent(),
    this.view = const Value.absent(),
    this.category = const Value.absent(),
    this.category_name = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<Berita> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? date,
    Expression<String>? description,
    Expression<String>? img,
    Expression<String>? org_id,
    Expression<int>? view,
    Expression<String>? category,
    Expression<String>? category_name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (date != null) 'date': date,
      if (description != null) 'description': description,
      if (img != null) 'img': img,
      if (org_id != null) 'org_id': org_id,
      if (view != null) 'view': view,
      if (category != null) 'category': category,
      if (category_name != null) 'category_name': category_name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BeritasCompanion copyWith(
      {Value<String>? id,
      Value<String?>? title,
      Value<int?>? date,
      Value<String?>? description,
      Value<String?>? img,
      Value<String?>? org_id,
      Value<int?>? view,
      Value<String?>? category,
      Value<String?>? category_name,
      Value<int>? rowid}) {
    return BeritasCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      description: description ?? this.description,
      img: img ?? this.img,
      org_id: org_id ?? this.org_id,
      view: view ?? this.view,
      category: category ?? this.category,
      category_name: category_name ?? this.category_name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (date.present) {
      map['date'] = Variable<int>(date.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (img.present) {
      map['img'] = Variable<String>(img.value);
    }
    if (org_id.present) {
      map['org_id'] = Variable<String>(org_id.value);
    }
    if (view.present) {
      map['view'] = Variable<int>(view.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (category_name.present) {
      map['category_name'] = Variable<String>(category_name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BeritasCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('description: $description, ')
          ..write('img: $img, ')
          ..write('org_id: $org_id, ')
          ..write('view: $view, ')
          ..write('category: $category, ')
          ..write('category_name: $category_name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcaraPartisipansTable extends AcaraPartisipans
    with TableInfo<$AcaraPartisipansTable, AcaraPartisipan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcaraPartisipansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _event_idMeta =
      const VerificationMeta('event_id');
  @override
  late final GeneratedColumn<String> event_id = GeneratedColumn<String>(
      'event_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _event_nameMeta =
      const VerificationMeta('event_name');
  @override
  late final GeneratedColumn<String> event_name = GeneratedColumn<String>(
      'event_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _org_idMeta = const VerificationMeta('org_id');
  @override
  late final GeneratedColumn<String> org_id = GeneratedColumn<String>(
      'org_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _participant_idMeta =
      const VerificationMeta('participant_id');
  @override
  late final GeneratedColumn<String> participant_id = GeneratedColumn<String>(
      'participant_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _participant_nameMeta =
      const VerificationMeta('participant_name');
  @override
  late final GeneratedColumn<String> participant_name = GeneratedColumn<String>(
      'participant_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
      'status', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<int> date = GeneratedColumn<int>(
      'date', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        event_id,
        event_name,
        org_id,
        participant_id,
        participant_name,
        status,
        date
      ];
  @override
  String get aliasedName => _alias ?? 'acara_partisipans';
  @override
  String get actualTableName => 'acara_partisipans';
  @override
  VerificationContext validateIntegrity(Insertable<AcaraPartisipan> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(_event_idMeta,
          event_id.isAcceptableOrUnknown(data['event_id']!, _event_idMeta));
    }
    if (data.containsKey('event_name')) {
      context.handle(
          _event_nameMeta,
          event_name.isAcceptableOrUnknown(
              data['event_name']!, _event_nameMeta));
    }
    if (data.containsKey('org_id')) {
      context.handle(_org_idMeta,
          org_id.isAcceptableOrUnknown(data['org_id']!, _org_idMeta));
    }
    if (data.containsKey('participant_id')) {
      context.handle(
          _participant_idMeta,
          participant_id.isAcceptableOrUnknown(
              data['participant_id']!, _participant_idMeta));
    }
    if (data.containsKey('participant_name')) {
      context.handle(
          _participant_nameMeta,
          participant_name.isAcceptableOrUnknown(
              data['participant_name']!, _participant_nameMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcaraPartisipan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcaraPartisipan(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      event_id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_id']),
      event_name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_name']),
      org_id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}org_id']),
      participant_id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}participant_id']),
      participant_name: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}participant_name']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}status']),
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}date']),
    );
  }

  @override
  $AcaraPartisipansTable createAlias(String alias) {
    return $AcaraPartisipansTable(attachedDatabase, alias);
  }
}

class AcaraPartisipan extends DataClass implements Insertable<AcaraPartisipan> {
  final String id;
  final String? event_id;
  final String? event_name;
  final String? org_id;
  final String? participant_id;
  final String? participant_name;
  final int? status;
  final int? date;
  const AcaraPartisipan(
      {required this.id,
      this.event_id,
      this.event_name,
      this.org_id,
      this.participant_id,
      this.participant_name,
      this.status,
      this.date});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || event_id != null) {
      map['event_id'] = Variable<String>(event_id);
    }
    if (!nullToAbsent || event_name != null) {
      map['event_name'] = Variable<String>(event_name);
    }
    if (!nullToAbsent || org_id != null) {
      map['org_id'] = Variable<String>(org_id);
    }
    if (!nullToAbsent || participant_id != null) {
      map['participant_id'] = Variable<String>(participant_id);
    }
    if (!nullToAbsent || participant_name != null) {
      map['participant_name'] = Variable<String>(participant_name);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<int>(status);
    }
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<int>(date);
    }
    return map;
  }

  AcaraPartisipansCompanion toCompanion(bool nullToAbsent) {
    return AcaraPartisipansCompanion(
      id: Value(id),
      event_id: event_id == null && nullToAbsent
          ? const Value.absent()
          : Value(event_id),
      event_name: event_name == null && nullToAbsent
          ? const Value.absent()
          : Value(event_name),
      org_id:
          org_id == null && nullToAbsent ? const Value.absent() : Value(org_id),
      participant_id: participant_id == null && nullToAbsent
          ? const Value.absent()
          : Value(participant_id),
      participant_name: participant_name == null && nullToAbsent
          ? const Value.absent()
          : Value(participant_name),
      status:
          status == null && nullToAbsent ? const Value.absent() : Value(status),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
    );
  }

  factory AcaraPartisipan.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcaraPartisipan(
      id: serializer.fromJson<String>(json['id']),
      event_id: serializer.fromJson<String?>(json['event_id']),
      event_name: serializer.fromJson<String?>(json['event_name']),
      org_id: serializer.fromJson<String?>(json['org_id']),
      participant_id: serializer.fromJson<String?>(json['participant_id']),
      participant_name: serializer.fromJson<String?>(json['participant_name']),
      status: serializer.fromJson<int?>(json['status']),
      date: serializer.fromJson<int?>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'event_id': serializer.toJson<String?>(event_id),
      'event_name': serializer.toJson<String?>(event_name),
      'org_id': serializer.toJson<String?>(org_id),
      'participant_id': serializer.toJson<String?>(participant_id),
      'participant_name': serializer.toJson<String?>(participant_name),
      'status': serializer.toJson<int?>(status),
      'date': serializer.toJson<int?>(date),
    };
  }

  AcaraPartisipan copyWith(
          {String? id,
          Value<String?> event_id = const Value.absent(),
          Value<String?> event_name = const Value.absent(),
          Value<String?> org_id = const Value.absent(),
          Value<String?> participant_id = const Value.absent(),
          Value<String?> participant_name = const Value.absent(),
          Value<int?> status = const Value.absent(),
          Value<int?> date = const Value.absent()}) =>
      AcaraPartisipan(
        id: id ?? this.id,
        event_id: event_id.present ? event_id.value : this.event_id,
        event_name: event_name.present ? event_name.value : this.event_name,
        org_id: org_id.present ? org_id.value : this.org_id,
        participant_id:
            participant_id.present ? participant_id.value : this.participant_id,
        participant_name: participant_name.present
            ? participant_name.value
            : this.participant_name,
        status: status.present ? status.value : this.status,
        date: date.present ? date.value : this.date,
      );
  @override
  String toString() {
    return (StringBuffer('AcaraPartisipan(')
          ..write('id: $id, ')
          ..write('event_id: $event_id, ')
          ..write('event_name: $event_name, ')
          ..write('org_id: $org_id, ')
          ..write('participant_id: $participant_id, ')
          ..write('participant_name: $participant_name, ')
          ..write('status: $status, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, event_id, event_name, org_id,
      participant_id, participant_name, status, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcaraPartisipan &&
          other.id == this.id &&
          other.event_id == this.event_id &&
          other.event_name == this.event_name &&
          other.org_id == this.org_id &&
          other.participant_id == this.participant_id &&
          other.participant_name == this.participant_name &&
          other.status == this.status &&
          other.date == this.date);
}

class AcaraPartisipansCompanion extends UpdateCompanion<AcaraPartisipan> {
  final Value<String> id;
  final Value<String?> event_id;
  final Value<String?> event_name;
  final Value<String?> org_id;
  final Value<String?> participant_id;
  final Value<String?> participant_name;
  final Value<int?> status;
  final Value<int?> date;
  final Value<int> rowid;
  const AcaraPartisipansCompanion({
    this.id = const Value.absent(),
    this.event_id = const Value.absent(),
    this.event_name = const Value.absent(),
    this.org_id = const Value.absent(),
    this.participant_id = const Value.absent(),
    this.participant_name = const Value.absent(),
    this.status = const Value.absent(),
    this.date = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcaraPartisipansCompanion.insert({
    required String id,
    this.event_id = const Value.absent(),
    this.event_name = const Value.absent(),
    this.org_id = const Value.absent(),
    this.participant_id = const Value.absent(),
    this.participant_name = const Value.absent(),
    this.status = const Value.absent(),
    this.date = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<AcaraPartisipan> custom({
    Expression<String>? id,
    Expression<String>? event_id,
    Expression<String>? event_name,
    Expression<String>? org_id,
    Expression<String>? participant_id,
    Expression<String>? participant_name,
    Expression<int>? status,
    Expression<int>? date,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (event_id != null) 'event_id': event_id,
      if (event_name != null) 'event_name': event_name,
      if (org_id != null) 'org_id': org_id,
      if (participant_id != null) 'participant_id': participant_id,
      if (participant_name != null) 'participant_name': participant_name,
      if (status != null) 'status': status,
      if (date != null) 'date': date,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcaraPartisipansCompanion copyWith(
      {Value<String>? id,
      Value<String?>? event_id,
      Value<String?>? event_name,
      Value<String?>? org_id,
      Value<String?>? participant_id,
      Value<String?>? participant_name,
      Value<int?>? status,
      Value<int?>? date,
      Value<int>? rowid}) {
    return AcaraPartisipansCompanion(
      id: id ?? this.id,
      event_id: event_id ?? this.event_id,
      event_name: event_name ?? this.event_name,
      org_id: org_id ?? this.org_id,
      participant_id: participant_id ?? this.participant_id,
      participant_name: participant_name ?? this.participant_name,
      status: status ?? this.status,
      date: date ?? this.date,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (event_id.present) {
      map['event_id'] = Variable<String>(event_id.value);
    }
    if (event_name.present) {
      map['event_name'] = Variable<String>(event_name.value);
    }
    if (org_id.present) {
      map['org_id'] = Variable<String>(org_id.value);
    }
    if (participant_id.present) {
      map['participant_id'] = Variable<String>(participant_id.value);
    }
    if (participant_name.present) {
      map['participant_name'] = Variable<String>(participant_name.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (date.present) {
      map['date'] = Variable<int>(date.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcaraPartisipansCompanion(')
          ..write('id: $id, ')
          ..write('event_id: $event_id, ')
          ..write('event_name: $event_name, ')
          ..write('org_id: $org_id, ')
          ..write('participant_id: $participant_id, ')
          ..write('participant_name: $participant_name, ')
          ..write('status: $status, ')
          ..write('date: $date, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  late final $AcarasTable acaras = $AcarasTable(this);
  late final $BeritasTable beritas = $BeritasTable(this);
  late final $AcaraPartisipansTable acaraPartisipans =
      $AcaraPartisipansTable(this);
  late final AcaraDao acaraDao = AcaraDao(this as AppDatabase);
  late final BeritaDao beritaDao = BeritaDao(this as AppDatabase);
  late final AcaraPartisipanDao acaraPartisipanDao =
      AcaraPartisipanDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [acaras, beritas, acaraPartisipans];
}

mixin _$AcaraDaoMixin on DatabaseAccessor<AppDatabase> {
  $AcarasTable get acaras => attachedDatabase.acaras;
}
mixin _$BeritaDaoMixin on DatabaseAccessor<AppDatabase> {
  $BeritasTable get beritas => attachedDatabase.beritas;
}
mixin _$AcaraPartisipanDaoMixin on DatabaseAccessor<AppDatabase> {
  $AcaraPartisipansTable get acaraPartisipans =>
      attachedDatabase.acaraPartisipans;
}
