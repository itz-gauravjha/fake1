// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MedicinesTable extends Medicines
    with TableInfo<$MedicinesTable, Medicine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _guidMeta = const VerificationMeta('guid');
  @override
  late final GeneratedColumn<String> guid = GeneratedColumn<String>(
    'guid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batchNoMeta = const VerificationMeta(
    'batchNo',
  );
  @override
  late final GeneratedColumn<String> batchNo = GeneratedColumn<String>(
    'batch_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiryDateMeta = const VerificationMeta(
    'expiryDate',
  );
  @override
  late final GeneratedColumn<String> expiryDate = GeneratedColumn<String>(
    'expiry_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchasePriceMeta = const VerificationMeta(
    'purchasePrice',
  );
  @override
  late final GeneratedColumn<double> purchasePrice = GeneratedColumn<double>(
    'purchase_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sellingPriceMeta = const VerificationMeta(
    'sellingPrice',
  );
  @override
  late final GeneratedColumn<double> sellingPrice = GeneratedColumn<double>(
    'selling_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gstPercentMeta = const VerificationMeta(
    'gstPercent',
  );
  @override
  late final GeneratedColumn<double> gstPercent = GeneratedColumn<double>(
    'gst_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hsnCodeMeta = const VerificationMeta(
    'hsnCode',
  );
  @override
  late final GeneratedColumn<String> hsnCode = GeneratedColumn<String>(
    'hsn_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distributorNameMeta = const VerificationMeta(
    'distributorName',
  );
  @override
  late final GeneratedColumn<String> distributorName = GeneratedColumn<String>(
    'distributor_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distributorBillNoMeta = const VerificationMeta(
    'distributorBillNo',
  );
  @override
  late final GeneratedColumn<String> distributorBillNo =
      GeneratedColumn<String>(
        'distributor_bill_no',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _productAddedTimeMeta = const VerificationMeta(
    'productAddedTime',
  );
  @override
  late final GeneratedColumn<String> productAddedTime = GeneratedColumn<String>(
    'product_added_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    guid,
    name,
    batchNo,
    expiryDate,
    qty,
    purchasePrice,
    sellingPrice,
    gstPercent,
    hsnCode,
    distributorName,
    distributorBillNo,
    productAddedTime,
    updatedAt,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medicines';
  @override
  VerificationContext validateIntegrity(
    Insertable<Medicine> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('guid')) {
      context.handle(
        _guidMeta,
        guid.isAcceptableOrUnknown(data['guid']!, _guidMeta),
      );
    } else if (isInserting) {
      context.missing(_guidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('batch_no')) {
      context.handle(
        _batchNoMeta,
        batchNo.isAcceptableOrUnknown(data['batch_no']!, _batchNoMeta),
      );
    } else if (isInserting) {
      context.missing(_batchNoMeta);
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
        _expiryDateMeta,
        expiryDate.isAcceptableOrUnknown(data['expiry_date']!, _expiryDateMeta),
      );
    } else if (isInserting) {
      context.missing(_expiryDateMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
        _purchasePriceMeta,
        purchasePrice.isAcceptableOrUnknown(
          data['purchase_price']!,
          _purchasePriceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchasePriceMeta);
    }
    if (data.containsKey('selling_price')) {
      context.handle(
        _sellingPriceMeta,
        sellingPrice.isAcceptableOrUnknown(
          data['selling_price']!,
          _sellingPriceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sellingPriceMeta);
    }
    if (data.containsKey('gst_percent')) {
      context.handle(
        _gstPercentMeta,
        gstPercent.isAcceptableOrUnknown(data['gst_percent']!, _gstPercentMeta),
      );
    } else if (isInserting) {
      context.missing(_gstPercentMeta);
    }
    if (data.containsKey('hsn_code')) {
      context.handle(
        _hsnCodeMeta,
        hsnCode.isAcceptableOrUnknown(data['hsn_code']!, _hsnCodeMeta),
      );
    }
    if (data.containsKey('distributor_name')) {
      context.handle(
        _distributorNameMeta,
        distributorName.isAcceptableOrUnknown(
          data['distributor_name']!,
          _distributorNameMeta,
        ),
      );
    }
    if (data.containsKey('distributor_bill_no')) {
      context.handle(
        _distributorBillNoMeta,
        distributorBillNo.isAcceptableOrUnknown(
          data['distributor_bill_no']!,
          _distributorBillNoMeta,
        ),
      );
    }
    if (data.containsKey('product_added_time')) {
      context.handle(
        _productAddedTimeMeta,
        productAddedTime.isAcceptableOrUnknown(
          data['product_added_time']!,
          _productAddedTimeMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {guid};
  @override
  Medicine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Medicine(
      guid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      batchNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_no'],
      )!,
      expiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expiry_date'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty'],
      )!,
      purchasePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_price'],
      )!,
      sellingPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}selling_price'],
      )!,
      gstPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gst_percent'],
      )!,
      hsnCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hsn_code'],
      ),
      distributorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}distributor_name'],
      ),
      distributorBillNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}distributor_bill_no'],
      ),
      productAddedTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_added_time'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $MedicinesTable createAlias(String alias) {
    return $MedicinesTable(attachedDatabase, alias);
  }
}

class Medicine extends DataClass implements Insertable<Medicine> {
  final String guid;
  final String name;
  final String batchNo;
  final String expiryDate;
  final int qty;
  final double purchasePrice;
  final double sellingPrice;
  final double gstPercent;
  final String? hsnCode;
  final String? distributorName;
  final String? distributorBillNo;
  final String? productAddedTime;
  final String updatedAt;
  final bool synced;
  const Medicine({
    required this.guid,
    required this.name,
    required this.batchNo,
    required this.expiryDate,
    required this.qty,
    required this.purchasePrice,
    required this.sellingPrice,
    required this.gstPercent,
    this.hsnCode,
    this.distributorName,
    this.distributorBillNo,
    this.productAddedTime,
    required this.updatedAt,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['guid'] = Variable<String>(guid);
    map['name'] = Variable<String>(name);
    map['batch_no'] = Variable<String>(batchNo);
    map['expiry_date'] = Variable<String>(expiryDate);
    map['qty'] = Variable<int>(qty);
    map['purchase_price'] = Variable<double>(purchasePrice);
    map['selling_price'] = Variable<double>(sellingPrice);
    map['gst_percent'] = Variable<double>(gstPercent);
    if (!nullToAbsent || hsnCode != null) {
      map['hsn_code'] = Variable<String>(hsnCode);
    }
    if (!nullToAbsent || distributorName != null) {
      map['distributor_name'] = Variable<String>(distributorName);
    }
    if (!nullToAbsent || distributorBillNo != null) {
      map['distributor_bill_no'] = Variable<String>(distributorBillNo);
    }
    if (!nullToAbsent || productAddedTime != null) {
      map['product_added_time'] = Variable<String>(productAddedTime);
    }
    map['updated_at'] = Variable<String>(updatedAt);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  MedicinesCompanion toCompanion(bool nullToAbsent) {
    return MedicinesCompanion(
      guid: Value(guid),
      name: Value(name),
      batchNo: Value(batchNo),
      expiryDate: Value(expiryDate),
      qty: Value(qty),
      purchasePrice: Value(purchasePrice),
      sellingPrice: Value(sellingPrice),
      gstPercent: Value(gstPercent),
      hsnCode: hsnCode == null && nullToAbsent
          ? const Value.absent()
          : Value(hsnCode),
      distributorName: distributorName == null && nullToAbsent
          ? const Value.absent()
          : Value(distributorName),
      distributorBillNo: distributorBillNo == null && nullToAbsent
          ? const Value.absent()
          : Value(distributorBillNo),
      productAddedTime: productAddedTime == null && nullToAbsent
          ? const Value.absent()
          : Value(productAddedTime),
      updatedAt: Value(updatedAt),
      synced: Value(synced),
    );
  }

  factory Medicine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Medicine(
      guid: serializer.fromJson<String>(json['guid']),
      name: serializer.fromJson<String>(json['name']),
      batchNo: serializer.fromJson<String>(json['batchNo']),
      expiryDate: serializer.fromJson<String>(json['expiryDate']),
      qty: serializer.fromJson<int>(json['qty']),
      purchasePrice: serializer.fromJson<double>(json['purchasePrice']),
      sellingPrice: serializer.fromJson<double>(json['sellingPrice']),
      gstPercent: serializer.fromJson<double>(json['gstPercent']),
      hsnCode: serializer.fromJson<String?>(json['hsnCode']),
      distributorName: serializer.fromJson<String?>(json['distributorName']),
      distributorBillNo: serializer.fromJson<String?>(
        json['distributorBillNo'],
      ),
      productAddedTime: serializer.fromJson<String?>(json['productAddedTime']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'guid': serializer.toJson<String>(guid),
      'name': serializer.toJson<String>(name),
      'batchNo': serializer.toJson<String>(batchNo),
      'expiryDate': serializer.toJson<String>(expiryDate),
      'qty': serializer.toJson<int>(qty),
      'purchasePrice': serializer.toJson<double>(purchasePrice),
      'sellingPrice': serializer.toJson<double>(sellingPrice),
      'gstPercent': serializer.toJson<double>(gstPercent),
      'hsnCode': serializer.toJson<String?>(hsnCode),
      'distributorName': serializer.toJson<String?>(distributorName),
      'distributorBillNo': serializer.toJson<String?>(distributorBillNo),
      'productAddedTime': serializer.toJson<String?>(productAddedTime),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  Medicine copyWith({
    String? guid,
    String? name,
    String? batchNo,
    String? expiryDate,
    int? qty,
    double? purchasePrice,
    double? sellingPrice,
    double? gstPercent,
    Value<String?> hsnCode = const Value.absent(),
    Value<String?> distributorName = const Value.absent(),
    Value<String?> distributorBillNo = const Value.absent(),
    Value<String?> productAddedTime = const Value.absent(),
    String? updatedAt,
    bool? synced,
  }) => Medicine(
    guid: guid ?? this.guid,
    name: name ?? this.name,
    batchNo: batchNo ?? this.batchNo,
    expiryDate: expiryDate ?? this.expiryDate,
    qty: qty ?? this.qty,
    purchasePrice: purchasePrice ?? this.purchasePrice,
    sellingPrice: sellingPrice ?? this.sellingPrice,
    gstPercent: gstPercent ?? this.gstPercent,
    hsnCode: hsnCode.present ? hsnCode.value : this.hsnCode,
    distributorName: distributorName.present
        ? distributorName.value
        : this.distributorName,
    distributorBillNo: distributorBillNo.present
        ? distributorBillNo.value
        : this.distributorBillNo,
    productAddedTime: productAddedTime.present
        ? productAddedTime.value
        : this.productAddedTime,
    updatedAt: updatedAt ?? this.updatedAt,
    synced: synced ?? this.synced,
  );
  Medicine copyWithCompanion(MedicinesCompanion data) {
    return Medicine(
      guid: data.guid.present ? data.guid.value : this.guid,
      name: data.name.present ? data.name.value : this.name,
      batchNo: data.batchNo.present ? data.batchNo.value : this.batchNo,
      expiryDate: data.expiryDate.present
          ? data.expiryDate.value
          : this.expiryDate,
      qty: data.qty.present ? data.qty.value : this.qty,
      purchasePrice: data.purchasePrice.present
          ? data.purchasePrice.value
          : this.purchasePrice,
      sellingPrice: data.sellingPrice.present
          ? data.sellingPrice.value
          : this.sellingPrice,
      gstPercent: data.gstPercent.present
          ? data.gstPercent.value
          : this.gstPercent,
      hsnCode: data.hsnCode.present ? data.hsnCode.value : this.hsnCode,
      distributorName: data.distributorName.present
          ? data.distributorName.value
          : this.distributorName,
      distributorBillNo: data.distributorBillNo.present
          ? data.distributorBillNo.value
          : this.distributorBillNo,
      productAddedTime: data.productAddedTime.present
          ? data.productAddedTime.value
          : this.productAddedTime,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Medicine(')
          ..write('guid: $guid, ')
          ..write('name: $name, ')
          ..write('batchNo: $batchNo, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('qty: $qty, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('sellingPrice: $sellingPrice, ')
          ..write('gstPercent: $gstPercent, ')
          ..write('hsnCode: $hsnCode, ')
          ..write('distributorName: $distributorName, ')
          ..write('distributorBillNo: $distributorBillNo, ')
          ..write('productAddedTime: $productAddedTime, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    guid,
    name,
    batchNo,
    expiryDate,
    qty,
    purchasePrice,
    sellingPrice,
    gstPercent,
    hsnCode,
    distributorName,
    distributorBillNo,
    productAddedTime,
    updatedAt,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Medicine &&
          other.guid == this.guid &&
          other.name == this.name &&
          other.batchNo == this.batchNo &&
          other.expiryDate == this.expiryDate &&
          other.qty == this.qty &&
          other.purchasePrice == this.purchasePrice &&
          other.sellingPrice == this.sellingPrice &&
          other.gstPercent == this.gstPercent &&
          other.hsnCode == this.hsnCode &&
          other.distributorName == this.distributorName &&
          other.distributorBillNo == this.distributorBillNo &&
          other.productAddedTime == this.productAddedTime &&
          other.updatedAt == this.updatedAt &&
          other.synced == this.synced);
}

class MedicinesCompanion extends UpdateCompanion<Medicine> {
  final Value<String> guid;
  final Value<String> name;
  final Value<String> batchNo;
  final Value<String> expiryDate;
  final Value<int> qty;
  final Value<double> purchasePrice;
  final Value<double> sellingPrice;
  final Value<double> gstPercent;
  final Value<String?> hsnCode;
  final Value<String?> distributorName;
  final Value<String?> distributorBillNo;
  final Value<String?> productAddedTime;
  final Value<String> updatedAt;
  final Value<bool> synced;
  final Value<int> rowid;
  const MedicinesCompanion({
    this.guid = const Value.absent(),
    this.name = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.qty = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.sellingPrice = const Value.absent(),
    this.gstPercent = const Value.absent(),
    this.hsnCode = const Value.absent(),
    this.distributorName = const Value.absent(),
    this.distributorBillNo = const Value.absent(),
    this.productAddedTime = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicinesCompanion.insert({
    required String guid,
    required String name,
    required String batchNo,
    required String expiryDate,
    required int qty,
    required double purchasePrice,
    required double sellingPrice,
    required double gstPercent,
    this.hsnCode = const Value.absent(),
    this.distributorName = const Value.absent(),
    this.distributorBillNo = const Value.absent(),
    this.productAddedTime = const Value.absent(),
    required String updatedAt,
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : guid = Value(guid),
       name = Value(name),
       batchNo = Value(batchNo),
       expiryDate = Value(expiryDate),
       qty = Value(qty),
       purchasePrice = Value(purchasePrice),
       sellingPrice = Value(sellingPrice),
       gstPercent = Value(gstPercent),
       updatedAt = Value(updatedAt);
  static Insertable<Medicine> custom({
    Expression<String>? guid,
    Expression<String>? name,
    Expression<String>? batchNo,
    Expression<String>? expiryDate,
    Expression<int>? qty,
    Expression<double>? purchasePrice,
    Expression<double>? sellingPrice,
    Expression<double>? gstPercent,
    Expression<String>? hsnCode,
    Expression<String>? distributorName,
    Expression<String>? distributorBillNo,
    Expression<String>? productAddedTime,
    Expression<String>? updatedAt,
    Expression<bool>? synced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (guid != null) 'guid': guid,
      if (name != null) 'name': name,
      if (batchNo != null) 'batch_no': batchNo,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (qty != null) 'qty': qty,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (sellingPrice != null) 'selling_price': sellingPrice,
      if (gstPercent != null) 'gst_percent': gstPercent,
      if (hsnCode != null) 'hsn_code': hsnCode,
      if (distributorName != null) 'distributor_name': distributorName,
      if (distributorBillNo != null) 'distributor_bill_no': distributorBillNo,
      if (productAddedTime != null) 'product_added_time': productAddedTime,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (synced != null) 'synced': synced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicinesCompanion copyWith({
    Value<String>? guid,
    Value<String>? name,
    Value<String>? batchNo,
    Value<String>? expiryDate,
    Value<int>? qty,
    Value<double>? purchasePrice,
    Value<double>? sellingPrice,
    Value<double>? gstPercent,
    Value<String?>? hsnCode,
    Value<String?>? distributorName,
    Value<String?>? distributorBillNo,
    Value<String?>? productAddedTime,
    Value<String>? updatedAt,
    Value<bool>? synced,
    Value<int>? rowid,
  }) {
    return MedicinesCompanion(
      guid: guid ?? this.guid,
      name: name ?? this.name,
      batchNo: batchNo ?? this.batchNo,
      expiryDate: expiryDate ?? this.expiryDate,
      qty: qty ?? this.qty,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      gstPercent: gstPercent ?? this.gstPercent,
      hsnCode: hsnCode ?? this.hsnCode,
      distributorName: distributorName ?? this.distributorName,
      distributorBillNo: distributorBillNo ?? this.distributorBillNo,
      productAddedTime: productAddedTime ?? this.productAddedTime,
      updatedAt: updatedAt ?? this.updatedAt,
      synced: synced ?? this.synced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (guid.present) {
      map['guid'] = Variable<String>(guid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (batchNo.present) {
      map['batch_no'] = Variable<String>(batchNo.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<String>(expiryDate.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<double>(purchasePrice.value);
    }
    if (sellingPrice.present) {
      map['selling_price'] = Variable<double>(sellingPrice.value);
    }
    if (gstPercent.present) {
      map['gst_percent'] = Variable<double>(gstPercent.value);
    }
    if (hsnCode.present) {
      map['hsn_code'] = Variable<String>(hsnCode.value);
    }
    if (distributorName.present) {
      map['distributor_name'] = Variable<String>(distributorName.value);
    }
    if (distributorBillNo.present) {
      map['distributor_bill_no'] = Variable<String>(distributorBillNo.value);
    }
    if (productAddedTime.present) {
      map['product_added_time'] = Variable<String>(productAddedTime.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicinesCompanion(')
          ..write('guid: $guid, ')
          ..write('name: $name, ')
          ..write('batchNo: $batchNo, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('qty: $qty, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('sellingPrice: $sellingPrice, ')
          ..write('gstPercent: $gstPercent, ')
          ..write('hsnCode: $hsnCode, ')
          ..write('distributorName: $distributorName, ')
          ..write('distributorBillNo: $distributorBillNo, ')
          ..write('productAddedTime: $productAddedTime, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synced: $synced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SalesTable extends Sales with TableInfo<$SalesTable, Sale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _guidMeta = const VerificationMeta('guid');
  @override
  late final GeneratedColumn<String> guid = GeneratedColumn<String>(
    'guid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invoiceNoMeta = const VerificationMeta(
    'invoiceNo',
  );
  @override
  late final GeneratedColumn<String> invoiceNo = GeneratedColumn<String>(
    'invoice_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saleDateTimeMeta = const VerificationMeta(
    'saleDateTime',
  );
  @override
  late final GeneratedColumn<String> saleDateTime = GeneratedColumn<String>(
    'sale_date_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _discountMeta = const VerificationMeta(
    'discount',
  );
  @override
  late final GeneratedColumn<double> discount = GeneratedColumn<double>(
    'discount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netAmountMeta = const VerificationMeta(
    'netAmount',
  );
  @override
  late final GeneratedColumn<double> netAmount = GeneratedColumn<double>(
    'net_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentModeMeta = const VerificationMeta(
    'paymentMode',
  );
  @override
  late final GeneratedColumn<String> paymentMode = GeneratedColumn<String>(
    'payment_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    guid,
    invoiceNo,
    saleDateTime,
    customerName,
    total,
    discount,
    netAmount,
    paymentMode,
    updatedAt,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sales';
  @override
  VerificationContext validateIntegrity(
    Insertable<Sale> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('guid')) {
      context.handle(
        _guidMeta,
        guid.isAcceptableOrUnknown(data['guid']!, _guidMeta),
      );
    } else if (isInserting) {
      context.missing(_guidMeta);
    }
    if (data.containsKey('invoice_no')) {
      context.handle(
        _invoiceNoMeta,
        invoiceNo.isAcceptableOrUnknown(data['invoice_no']!, _invoiceNoMeta),
      );
    } else if (isInserting) {
      context.missing(_invoiceNoMeta);
    }
    if (data.containsKey('sale_date_time')) {
      context.handle(
        _saleDateTimeMeta,
        saleDateTime.isAcceptableOrUnknown(
          data['sale_date_time']!,
          _saleDateTimeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_saleDateTimeMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('discount')) {
      context.handle(
        _discountMeta,
        discount.isAcceptableOrUnknown(data['discount']!, _discountMeta),
      );
    } else if (isInserting) {
      context.missing(_discountMeta);
    }
    if (data.containsKey('net_amount')) {
      context.handle(
        _netAmountMeta,
        netAmount.isAcceptableOrUnknown(data['net_amount']!, _netAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_netAmountMeta);
    }
    if (data.containsKey('payment_mode')) {
      context.handle(
        _paymentModeMeta,
        paymentMode.isAcceptableOrUnknown(
          data['payment_mode']!,
          _paymentModeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentModeMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {guid};
  @override
  Sale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sale(
      guid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guid'],
      )!,
      invoiceNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_no'],
      )!,
      saleDateTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_date_time'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      ),
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      discount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount'],
      )!,
      netAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}net_amount'],
      )!,
      paymentMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_mode'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $SalesTable createAlias(String alias) {
    return $SalesTable(attachedDatabase, alias);
  }
}

class Sale extends DataClass implements Insertable<Sale> {
  final String guid;
  final String invoiceNo;
  final String saleDateTime;
  final String? customerName;
  final double total;
  final double discount;
  final double netAmount;
  final String paymentMode;
  final String updatedAt;
  final bool synced;
  const Sale({
    required this.guid,
    required this.invoiceNo,
    required this.saleDateTime,
    this.customerName,
    required this.total,
    required this.discount,
    required this.netAmount,
    required this.paymentMode,
    required this.updatedAt,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['guid'] = Variable<String>(guid);
    map['invoice_no'] = Variable<String>(invoiceNo);
    map['sale_date_time'] = Variable<String>(saleDateTime);
    if (!nullToAbsent || customerName != null) {
      map['customer_name'] = Variable<String>(customerName);
    }
    map['total'] = Variable<double>(total);
    map['discount'] = Variable<double>(discount);
    map['net_amount'] = Variable<double>(netAmount);
    map['payment_mode'] = Variable<String>(paymentMode);
    map['updated_at'] = Variable<String>(updatedAt);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  SalesCompanion toCompanion(bool nullToAbsent) {
    return SalesCompanion(
      guid: Value(guid),
      invoiceNo: Value(invoiceNo),
      saleDateTime: Value(saleDateTime),
      customerName: customerName == null && nullToAbsent
          ? const Value.absent()
          : Value(customerName),
      total: Value(total),
      discount: Value(discount),
      netAmount: Value(netAmount),
      paymentMode: Value(paymentMode),
      updatedAt: Value(updatedAt),
      synced: Value(synced),
    );
  }

  factory Sale.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sale(
      guid: serializer.fromJson<String>(json['guid']),
      invoiceNo: serializer.fromJson<String>(json['invoiceNo']),
      saleDateTime: serializer.fromJson<String>(json['saleDateTime']),
      customerName: serializer.fromJson<String?>(json['customerName']),
      total: serializer.fromJson<double>(json['total']),
      discount: serializer.fromJson<double>(json['discount']),
      netAmount: serializer.fromJson<double>(json['netAmount']),
      paymentMode: serializer.fromJson<String>(json['paymentMode']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'guid': serializer.toJson<String>(guid),
      'invoiceNo': serializer.toJson<String>(invoiceNo),
      'saleDateTime': serializer.toJson<String>(saleDateTime),
      'customerName': serializer.toJson<String?>(customerName),
      'total': serializer.toJson<double>(total),
      'discount': serializer.toJson<double>(discount),
      'netAmount': serializer.toJson<double>(netAmount),
      'paymentMode': serializer.toJson<String>(paymentMode),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  Sale copyWith({
    String? guid,
    String? invoiceNo,
    String? saleDateTime,
    Value<String?> customerName = const Value.absent(),
    double? total,
    double? discount,
    double? netAmount,
    String? paymentMode,
    String? updatedAt,
    bool? synced,
  }) => Sale(
    guid: guid ?? this.guid,
    invoiceNo: invoiceNo ?? this.invoiceNo,
    saleDateTime: saleDateTime ?? this.saleDateTime,
    customerName: customerName.present ? customerName.value : this.customerName,
    total: total ?? this.total,
    discount: discount ?? this.discount,
    netAmount: netAmount ?? this.netAmount,
    paymentMode: paymentMode ?? this.paymentMode,
    updatedAt: updatedAt ?? this.updatedAt,
    synced: synced ?? this.synced,
  );
  Sale copyWithCompanion(SalesCompanion data) {
    return Sale(
      guid: data.guid.present ? data.guid.value : this.guid,
      invoiceNo: data.invoiceNo.present ? data.invoiceNo.value : this.invoiceNo,
      saleDateTime: data.saleDateTime.present
          ? data.saleDateTime.value
          : this.saleDateTime,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      total: data.total.present ? data.total.value : this.total,
      discount: data.discount.present ? data.discount.value : this.discount,
      netAmount: data.netAmount.present ? data.netAmount.value : this.netAmount,
      paymentMode: data.paymentMode.present
          ? data.paymentMode.value
          : this.paymentMode,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sale(')
          ..write('guid: $guid, ')
          ..write('invoiceNo: $invoiceNo, ')
          ..write('saleDateTime: $saleDateTime, ')
          ..write('customerName: $customerName, ')
          ..write('total: $total, ')
          ..write('discount: $discount, ')
          ..write('netAmount: $netAmount, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    guid,
    invoiceNo,
    saleDateTime,
    customerName,
    total,
    discount,
    netAmount,
    paymentMode,
    updatedAt,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sale &&
          other.guid == this.guid &&
          other.invoiceNo == this.invoiceNo &&
          other.saleDateTime == this.saleDateTime &&
          other.customerName == this.customerName &&
          other.total == this.total &&
          other.discount == this.discount &&
          other.netAmount == this.netAmount &&
          other.paymentMode == this.paymentMode &&
          other.updatedAt == this.updatedAt &&
          other.synced == this.synced);
}

class SalesCompanion extends UpdateCompanion<Sale> {
  final Value<String> guid;
  final Value<String> invoiceNo;
  final Value<String> saleDateTime;
  final Value<String?> customerName;
  final Value<double> total;
  final Value<double> discount;
  final Value<double> netAmount;
  final Value<String> paymentMode;
  final Value<String> updatedAt;
  final Value<bool> synced;
  final Value<int> rowid;
  const SalesCompanion({
    this.guid = const Value.absent(),
    this.invoiceNo = const Value.absent(),
    this.saleDateTime = const Value.absent(),
    this.customerName = const Value.absent(),
    this.total = const Value.absent(),
    this.discount = const Value.absent(),
    this.netAmount = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SalesCompanion.insert({
    required String guid,
    required String invoiceNo,
    required String saleDateTime,
    this.customerName = const Value.absent(),
    required double total,
    required double discount,
    required double netAmount,
    required String paymentMode,
    required String updatedAt,
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : guid = Value(guid),
       invoiceNo = Value(invoiceNo),
       saleDateTime = Value(saleDateTime),
       total = Value(total),
       discount = Value(discount),
       netAmount = Value(netAmount),
       paymentMode = Value(paymentMode),
       updatedAt = Value(updatedAt);
  static Insertable<Sale> custom({
    Expression<String>? guid,
    Expression<String>? invoiceNo,
    Expression<String>? saleDateTime,
    Expression<String>? customerName,
    Expression<double>? total,
    Expression<double>? discount,
    Expression<double>? netAmount,
    Expression<String>? paymentMode,
    Expression<String>? updatedAt,
    Expression<bool>? synced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (guid != null) 'guid': guid,
      if (invoiceNo != null) 'invoice_no': invoiceNo,
      if (saleDateTime != null) 'sale_date_time': saleDateTime,
      if (customerName != null) 'customer_name': customerName,
      if (total != null) 'total': total,
      if (discount != null) 'discount': discount,
      if (netAmount != null) 'net_amount': netAmount,
      if (paymentMode != null) 'payment_mode': paymentMode,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (synced != null) 'synced': synced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SalesCompanion copyWith({
    Value<String>? guid,
    Value<String>? invoiceNo,
    Value<String>? saleDateTime,
    Value<String?>? customerName,
    Value<double>? total,
    Value<double>? discount,
    Value<double>? netAmount,
    Value<String>? paymentMode,
    Value<String>? updatedAt,
    Value<bool>? synced,
    Value<int>? rowid,
  }) {
    return SalesCompanion(
      guid: guid ?? this.guid,
      invoiceNo: invoiceNo ?? this.invoiceNo,
      saleDateTime: saleDateTime ?? this.saleDateTime,
      customerName: customerName ?? this.customerName,
      total: total ?? this.total,
      discount: discount ?? this.discount,
      netAmount: netAmount ?? this.netAmount,
      paymentMode: paymentMode ?? this.paymentMode,
      updatedAt: updatedAt ?? this.updatedAt,
      synced: synced ?? this.synced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (guid.present) {
      map['guid'] = Variable<String>(guid.value);
    }
    if (invoiceNo.present) {
      map['invoice_no'] = Variable<String>(invoiceNo.value);
    }
    if (saleDateTime.present) {
      map['sale_date_time'] = Variable<String>(saleDateTime.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (discount.present) {
      map['discount'] = Variable<double>(discount.value);
    }
    if (netAmount.present) {
      map['net_amount'] = Variable<double>(netAmount.value);
    }
    if (paymentMode.present) {
      map['payment_mode'] = Variable<String>(paymentMode.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalesCompanion(')
          ..write('guid: $guid, ')
          ..write('invoiceNo: $invoiceNo, ')
          ..write('saleDateTime: $saleDateTime, ')
          ..write('customerName: $customerName, ')
          ..write('total: $total, ')
          ..write('discount: $discount, ')
          ..write('netAmount: $netAmount, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synced: $synced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SaleItemsTable extends SaleItems
    with TableInfo<$SaleItemsTable, SaleItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _guidMeta = const VerificationMeta('guid');
  @override
  late final GeneratedColumn<String> guid = GeneratedColumn<String>(
    'guid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saleGuidMeta = const VerificationMeta(
    'saleGuid',
  );
  @override
  late final GeneratedColumn<String> saleGuid = GeneratedColumn<String>(
    'sale_guid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicineGuidMeta = const VerificationMeta(
    'medicineGuid',
  );
  @override
  late final GeneratedColumn<String> medicineGuid = GeneratedColumn<String>(
    'medicine_guid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hsnCodeMeta = const VerificationMeta(
    'hsnCode',
  );
  @override
  late final GeneratedColumn<String> hsnCode = GeneratedColumn<String>(
    'hsn_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gstMeta = const VerificationMeta('gst');
  @override
  late final GeneratedColumn<double> gst = GeneratedColumn<double>(
    'gst',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    guid,
    saleGuid,
    medicineGuid,
    hsnCode,
    qty,
    price,
    gst,
    total,
    updatedAt,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('guid')) {
      context.handle(
        _guidMeta,
        guid.isAcceptableOrUnknown(data['guid']!, _guidMeta),
      );
    } else if (isInserting) {
      context.missing(_guidMeta);
    }
    if (data.containsKey('sale_guid')) {
      context.handle(
        _saleGuidMeta,
        saleGuid.isAcceptableOrUnknown(data['sale_guid']!, _saleGuidMeta),
      );
    } else if (isInserting) {
      context.missing(_saleGuidMeta);
    }
    if (data.containsKey('medicine_guid')) {
      context.handle(
        _medicineGuidMeta,
        medicineGuid.isAcceptableOrUnknown(
          data['medicine_guid']!,
          _medicineGuidMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicineGuidMeta);
    }
    if (data.containsKey('hsn_code')) {
      context.handle(
        _hsnCodeMeta,
        hsnCode.isAcceptableOrUnknown(data['hsn_code']!, _hsnCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_hsnCodeMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('gst')) {
      context.handle(
        _gstMeta,
        gst.isAcceptableOrUnknown(data['gst']!, _gstMeta),
      );
    } else if (isInserting) {
      context.missing(_gstMeta);
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {guid};
  @override
  SaleItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleItem(
      guid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guid'],
      )!,
      saleGuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_guid'],
      )!,
      medicineGuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medicine_guid'],
      )!,
      hsnCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hsn_code'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      )!,
      gst: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gst'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $SaleItemsTable createAlias(String alias) {
    return $SaleItemsTable(attachedDatabase, alias);
  }
}

class SaleItem extends DataClass implements Insertable<SaleItem> {
  final String guid;
  final String saleGuid;
  final String medicineGuid;
  final String hsnCode;
  final int qty;
  final double price;
  final double gst;
  final double total;
  final String updatedAt;
  final bool synced;
  const SaleItem({
    required this.guid,
    required this.saleGuid,
    required this.medicineGuid,
    required this.hsnCode,
    required this.qty,
    required this.price,
    required this.gst,
    required this.total,
    required this.updatedAt,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['guid'] = Variable<String>(guid);
    map['sale_guid'] = Variable<String>(saleGuid);
    map['medicine_guid'] = Variable<String>(medicineGuid);
    map['hsn_code'] = Variable<String>(hsnCode);
    map['qty'] = Variable<int>(qty);
    map['price'] = Variable<double>(price);
    map['gst'] = Variable<double>(gst);
    map['total'] = Variable<double>(total);
    map['updated_at'] = Variable<String>(updatedAt);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  SaleItemsCompanion toCompanion(bool nullToAbsent) {
    return SaleItemsCompanion(
      guid: Value(guid),
      saleGuid: Value(saleGuid),
      medicineGuid: Value(medicineGuid),
      hsnCode: Value(hsnCode),
      qty: Value(qty),
      price: Value(price),
      gst: Value(gst),
      total: Value(total),
      updatedAt: Value(updatedAt),
      synced: Value(synced),
    );
  }

  factory SaleItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleItem(
      guid: serializer.fromJson<String>(json['guid']),
      saleGuid: serializer.fromJson<String>(json['saleGuid']),
      medicineGuid: serializer.fromJson<String>(json['medicineGuid']),
      hsnCode: serializer.fromJson<String>(json['hsnCode']),
      qty: serializer.fromJson<int>(json['qty']),
      price: serializer.fromJson<double>(json['price']),
      gst: serializer.fromJson<double>(json['gst']),
      total: serializer.fromJson<double>(json['total']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'guid': serializer.toJson<String>(guid),
      'saleGuid': serializer.toJson<String>(saleGuid),
      'medicineGuid': serializer.toJson<String>(medicineGuid),
      'hsnCode': serializer.toJson<String>(hsnCode),
      'qty': serializer.toJson<int>(qty),
      'price': serializer.toJson<double>(price),
      'gst': serializer.toJson<double>(gst),
      'total': serializer.toJson<double>(total),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  SaleItem copyWith({
    String? guid,
    String? saleGuid,
    String? medicineGuid,
    String? hsnCode,
    int? qty,
    double? price,
    double? gst,
    double? total,
    String? updatedAt,
    bool? synced,
  }) => SaleItem(
    guid: guid ?? this.guid,
    saleGuid: saleGuid ?? this.saleGuid,
    medicineGuid: medicineGuid ?? this.medicineGuid,
    hsnCode: hsnCode ?? this.hsnCode,
    qty: qty ?? this.qty,
    price: price ?? this.price,
    gst: gst ?? this.gst,
    total: total ?? this.total,
    updatedAt: updatedAt ?? this.updatedAt,
    synced: synced ?? this.synced,
  );
  SaleItem copyWithCompanion(SaleItemsCompanion data) {
    return SaleItem(
      guid: data.guid.present ? data.guid.value : this.guid,
      saleGuid: data.saleGuid.present ? data.saleGuid.value : this.saleGuid,
      medicineGuid: data.medicineGuid.present
          ? data.medicineGuid.value
          : this.medicineGuid,
      hsnCode: data.hsnCode.present ? data.hsnCode.value : this.hsnCode,
      qty: data.qty.present ? data.qty.value : this.qty,
      price: data.price.present ? data.price.value : this.price,
      gst: data.gst.present ? data.gst.value : this.gst,
      total: data.total.present ? data.total.value : this.total,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleItem(')
          ..write('guid: $guid, ')
          ..write('saleGuid: $saleGuid, ')
          ..write('medicineGuid: $medicineGuid, ')
          ..write('hsnCode: $hsnCode, ')
          ..write('qty: $qty, ')
          ..write('price: $price, ')
          ..write('gst: $gst, ')
          ..write('total: $total, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    guid,
    saleGuid,
    medicineGuid,
    hsnCode,
    qty,
    price,
    gst,
    total,
    updatedAt,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleItem &&
          other.guid == this.guid &&
          other.saleGuid == this.saleGuid &&
          other.medicineGuid == this.medicineGuid &&
          other.hsnCode == this.hsnCode &&
          other.qty == this.qty &&
          other.price == this.price &&
          other.gst == this.gst &&
          other.total == this.total &&
          other.updatedAt == this.updatedAt &&
          other.synced == this.synced);
}

class SaleItemsCompanion extends UpdateCompanion<SaleItem> {
  final Value<String> guid;
  final Value<String> saleGuid;
  final Value<String> medicineGuid;
  final Value<String> hsnCode;
  final Value<int> qty;
  final Value<double> price;
  final Value<double> gst;
  final Value<double> total;
  final Value<String> updatedAt;
  final Value<bool> synced;
  final Value<int> rowid;
  const SaleItemsCompanion({
    this.guid = const Value.absent(),
    this.saleGuid = const Value.absent(),
    this.medicineGuid = const Value.absent(),
    this.hsnCode = const Value.absent(),
    this.qty = const Value.absent(),
    this.price = const Value.absent(),
    this.gst = const Value.absent(),
    this.total = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SaleItemsCompanion.insert({
    required String guid,
    required String saleGuid,
    required String medicineGuid,
    required String hsnCode,
    required int qty,
    required double price,
    required double gst,
    required double total,
    required String updatedAt,
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : guid = Value(guid),
       saleGuid = Value(saleGuid),
       medicineGuid = Value(medicineGuid),
       hsnCode = Value(hsnCode),
       qty = Value(qty),
       price = Value(price),
       gst = Value(gst),
       total = Value(total),
       updatedAt = Value(updatedAt);
  static Insertable<SaleItem> custom({
    Expression<String>? guid,
    Expression<String>? saleGuid,
    Expression<String>? medicineGuid,
    Expression<String>? hsnCode,
    Expression<int>? qty,
    Expression<double>? price,
    Expression<double>? gst,
    Expression<double>? total,
    Expression<String>? updatedAt,
    Expression<bool>? synced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (guid != null) 'guid': guid,
      if (saleGuid != null) 'sale_guid': saleGuid,
      if (medicineGuid != null) 'medicine_guid': medicineGuid,
      if (hsnCode != null) 'hsn_code': hsnCode,
      if (qty != null) 'qty': qty,
      if (price != null) 'price': price,
      if (gst != null) 'gst': gst,
      if (total != null) 'total': total,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (synced != null) 'synced': synced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SaleItemsCompanion copyWith({
    Value<String>? guid,
    Value<String>? saleGuid,
    Value<String>? medicineGuid,
    Value<String>? hsnCode,
    Value<int>? qty,
    Value<double>? price,
    Value<double>? gst,
    Value<double>? total,
    Value<String>? updatedAt,
    Value<bool>? synced,
    Value<int>? rowid,
  }) {
    return SaleItemsCompanion(
      guid: guid ?? this.guid,
      saleGuid: saleGuid ?? this.saleGuid,
      medicineGuid: medicineGuid ?? this.medicineGuid,
      hsnCode: hsnCode ?? this.hsnCode,
      qty: qty ?? this.qty,
      price: price ?? this.price,
      gst: gst ?? this.gst,
      total: total ?? this.total,
      updatedAt: updatedAt ?? this.updatedAt,
      synced: synced ?? this.synced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (guid.present) {
      map['guid'] = Variable<String>(guid.value);
    }
    if (saleGuid.present) {
      map['sale_guid'] = Variable<String>(saleGuid.value);
    }
    if (medicineGuid.present) {
      map['medicine_guid'] = Variable<String>(medicineGuid.value);
    }
    if (hsnCode.present) {
      map['hsn_code'] = Variable<String>(hsnCode.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (gst.present) {
      map['gst'] = Variable<double>(gst.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleItemsCompanion(')
          ..write('guid: $guid, ')
          ..write('saleGuid: $saleGuid, ')
          ..write('medicineGuid: $medicineGuid, ')
          ..write('hsnCode: $hsnCode, ')
          ..write('qty: $qty, ')
          ..write('price: $price, ')
          ..write('gst: $gst, ')
          ..write('total: $total, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synced: $synced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _syncTableMeta = const VerificationMeta(
    'syncTable',
  );
  @override
  late final GeneratedColumn<String> syncTable = GeneratedColumn<String>(
    'sync_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rowGuidMeta = const VerificationMeta(
    'rowGuid',
  );
  @override
  late final GeneratedColumn<String> rowGuid = GeneratedColumn<String>(
    'row_guid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<String> timestamp = GeneratedColumn<String>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncTable,
    rowGuid,
    operation,
    payload,
    synced,
    timestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sync_table')) {
      context.handle(
        _syncTableMeta,
        syncTable.isAcceptableOrUnknown(data['sync_table']!, _syncTableMeta),
      );
    } else if (isInserting) {
      context.missing(_syncTableMeta);
    }
    if (data.containsKey('row_guid')) {
      context.handle(
        _rowGuidMeta,
        rowGuid.isAcceptableOrUnknown(data['row_guid']!, _rowGuidMeta),
      );
    } else if (isInserting) {
      context.missing(_rowGuidMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      syncTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_table'],
      )!,
      rowGuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}row_guid'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timestamp'],
      )!,
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueData extends DataClass implements Insertable<SyncQueueData> {
  final int id;
  final String syncTable;
  final String rowGuid;
  final String operation;
  final String payload;
  final bool synced;
  final String timestamp;
  const SyncQueueData({
    required this.id,
    required this.syncTable,
    required this.rowGuid,
    required this.operation,
    required this.payload,
    required this.synced,
    required this.timestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sync_table'] = Variable<String>(syncTable);
    map['row_guid'] = Variable<String>(rowGuid);
    map['operation'] = Variable<String>(operation);
    map['payload'] = Variable<String>(payload);
    map['synced'] = Variable<bool>(synced);
    map['timestamp'] = Variable<String>(timestamp);
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      syncTable: Value(syncTable),
      rowGuid: Value(rowGuid),
      operation: Value(operation),
      payload: Value(payload),
      synced: Value(synced),
      timestamp: Value(timestamp),
    );
  }

  factory SyncQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueData(
      id: serializer.fromJson<int>(json['id']),
      syncTable: serializer.fromJson<String>(json['syncTable']),
      rowGuid: serializer.fromJson<String>(json['rowGuid']),
      operation: serializer.fromJson<String>(json['operation']),
      payload: serializer.fromJson<String>(json['payload']),
      synced: serializer.fromJson<bool>(json['synced']),
      timestamp: serializer.fromJson<String>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'syncTable': serializer.toJson<String>(syncTable),
      'rowGuid': serializer.toJson<String>(rowGuid),
      'operation': serializer.toJson<String>(operation),
      'payload': serializer.toJson<String>(payload),
      'synced': serializer.toJson<bool>(synced),
      'timestamp': serializer.toJson<String>(timestamp),
    };
  }

  SyncQueueData copyWith({
    int? id,
    String? syncTable,
    String? rowGuid,
    String? operation,
    String? payload,
    bool? synced,
    String? timestamp,
  }) => SyncQueueData(
    id: id ?? this.id,
    syncTable: syncTable ?? this.syncTable,
    rowGuid: rowGuid ?? this.rowGuid,
    operation: operation ?? this.operation,
    payload: payload ?? this.payload,
    synced: synced ?? this.synced,
    timestamp: timestamp ?? this.timestamp,
  );
  SyncQueueData copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueData(
      id: data.id.present ? data.id.value : this.id,
      syncTable: data.syncTable.present ? data.syncTable.value : this.syncTable,
      rowGuid: data.rowGuid.present ? data.rowGuid.value : this.rowGuid,
      operation: data.operation.present ? data.operation.value : this.operation,
      payload: data.payload.present ? data.payload.value : this.payload,
      synced: data.synced.present ? data.synced.value : this.synced,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueData(')
          ..write('id: $id, ')
          ..write('syncTable: $syncTable, ')
          ..write('rowGuid: $rowGuid, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('synced: $synced, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncTable,
    rowGuid,
    operation,
    payload,
    synced,
    timestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueData &&
          other.id == this.id &&
          other.syncTable == this.syncTable &&
          other.rowGuid == this.rowGuid &&
          other.operation == this.operation &&
          other.payload == this.payload &&
          other.synced == this.synced &&
          other.timestamp == this.timestamp);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueData> {
  final Value<int> id;
  final Value<String> syncTable;
  final Value<String> rowGuid;
  final Value<String> operation;
  final Value<String> payload;
  final Value<bool> synced;
  final Value<String> timestamp;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.syncTable = const Value.absent(),
    this.rowGuid = const Value.absent(),
    this.operation = const Value.absent(),
    this.payload = const Value.absent(),
    this.synced = const Value.absent(),
    this.timestamp = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.id = const Value.absent(),
    required String syncTable,
    required String rowGuid,
    required String operation,
    required String payload,
    this.synced = const Value.absent(),
    required String timestamp,
  }) : syncTable = Value(syncTable),
       rowGuid = Value(rowGuid),
       operation = Value(operation),
       payload = Value(payload),
       timestamp = Value(timestamp);
  static Insertable<SyncQueueData> custom({
    Expression<int>? id,
    Expression<String>? syncTable,
    Expression<String>? rowGuid,
    Expression<String>? operation,
    Expression<String>? payload,
    Expression<bool>? synced,
    Expression<String>? timestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncTable != null) 'sync_table': syncTable,
      if (rowGuid != null) 'row_guid': rowGuid,
      if (operation != null) 'operation': operation,
      if (payload != null) 'payload': payload,
      if (synced != null) 'synced': synced,
      if (timestamp != null) 'timestamp': timestamp,
    });
  }

  SyncQueueCompanion copyWith({
    Value<int>? id,
    Value<String>? syncTable,
    Value<String>? rowGuid,
    Value<String>? operation,
    Value<String>? payload,
    Value<bool>? synced,
    Value<String>? timestamp,
  }) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      syncTable: syncTable ?? this.syncTable,
      rowGuid: rowGuid ?? this.rowGuid,
      operation: operation ?? this.operation,
      payload: payload ?? this.payload,
      synced: synced ?? this.synced,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (syncTable.present) {
      map['sync_table'] = Variable<String>(syncTable.value);
    }
    if (rowGuid.present) {
      map['row_guid'] = Variable<String>(rowGuid.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<String>(timestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('syncTable: $syncTable, ')
          ..write('rowGuid: $rowGuid, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('synced: $synced, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MedicinesTable medicines = $MedicinesTable(this);
  late final $SalesTable sales = $SalesTable(this);
  late final $SaleItemsTable saleItems = $SaleItemsTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  late final MedicineDao medicineDao = MedicineDao(this as AppDatabase);
  late final InvoiceDao invoiceDao = InvoiceDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    medicines,
    sales,
    saleItems,
    syncQueue,
  ];
}

typedef $$MedicinesTableCreateCompanionBuilder =
    MedicinesCompanion Function({
      required String guid,
      required String name,
      required String batchNo,
      required String expiryDate,
      required int qty,
      required double purchasePrice,
      required double sellingPrice,
      required double gstPercent,
      Value<String?> hsnCode,
      Value<String?> distributorName,
      Value<String?> distributorBillNo,
      Value<String?> productAddedTime,
      required String updatedAt,
      Value<bool> synced,
      Value<int> rowid,
    });
typedef $$MedicinesTableUpdateCompanionBuilder =
    MedicinesCompanion Function({
      Value<String> guid,
      Value<String> name,
      Value<String> batchNo,
      Value<String> expiryDate,
      Value<int> qty,
      Value<double> purchasePrice,
      Value<double> sellingPrice,
      Value<double> gstPercent,
      Value<String?> hsnCode,
      Value<String?> distributorName,
      Value<String?> distributorBillNo,
      Value<String?> productAddedTime,
      Value<String> updatedAt,
      Value<bool> synced,
      Value<int> rowid,
    });

class $$MedicinesTableFilterComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sellingPrice => $composableBuilder(
    column: $table.sellingPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gstPercent => $composableBuilder(
    column: $table.gstPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hsnCode => $composableBuilder(
    column: $table.hsnCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get distributorName => $composableBuilder(
    column: $table.distributorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get distributorBillNo => $composableBuilder(
    column: $table.distributorBillNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productAddedTime => $composableBuilder(
    column: $table.productAddedTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedicinesTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sellingPrice => $composableBuilder(
    column: $table.sellingPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gstPercent => $composableBuilder(
    column: $table.gstPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hsnCode => $composableBuilder(
    column: $table.hsnCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get distributorName => $composableBuilder(
    column: $table.distributorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get distributorBillNo => $composableBuilder(
    column: $table.distributorBillNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productAddedTime => $composableBuilder(
    column: $table.productAddedTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get guid =>
      $composableBuilder(column: $table.guid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get batchNo =>
      $composableBuilder(column: $table.batchNo, builder: (column) => column);

  GeneratedColumn<String> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sellingPrice => $composableBuilder(
    column: $table.sellingPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gstPercent => $composableBuilder(
    column: $table.gstPercent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hsnCode =>
      $composableBuilder(column: $table.hsnCode, builder: (column) => column);

  GeneratedColumn<String> get distributorName => $composableBuilder(
    column: $table.distributorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get distributorBillNo => $composableBuilder(
    column: $table.distributorBillNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productAddedTime => $composableBuilder(
    column: $table.productAddedTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$MedicinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicinesTable,
          Medicine,
          $$MedicinesTableFilterComposer,
          $$MedicinesTableOrderingComposer,
          $$MedicinesTableAnnotationComposer,
          $$MedicinesTableCreateCompanionBuilder,
          $$MedicinesTableUpdateCompanionBuilder,
          (Medicine, BaseReferences<_$AppDatabase, $MedicinesTable, Medicine>),
          Medicine,
          PrefetchHooks Function()
        > {
  $$MedicinesTableTableManager(_$AppDatabase db, $MedicinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> guid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> batchNo = const Value.absent(),
                Value<String> expiryDate = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<double> purchasePrice = const Value.absent(),
                Value<double> sellingPrice = const Value.absent(),
                Value<double> gstPercent = const Value.absent(),
                Value<String?> hsnCode = const Value.absent(),
                Value<String?> distributorName = const Value.absent(),
                Value<String?> distributorBillNo = const Value.absent(),
                Value<String?> productAddedTime = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicinesCompanion(
                guid: guid,
                name: name,
                batchNo: batchNo,
                expiryDate: expiryDate,
                qty: qty,
                purchasePrice: purchasePrice,
                sellingPrice: sellingPrice,
                gstPercent: gstPercent,
                hsnCode: hsnCode,
                distributorName: distributorName,
                distributorBillNo: distributorBillNo,
                productAddedTime: productAddedTime,
                updatedAt: updatedAt,
                synced: synced,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String guid,
                required String name,
                required String batchNo,
                required String expiryDate,
                required int qty,
                required double purchasePrice,
                required double sellingPrice,
                required double gstPercent,
                Value<String?> hsnCode = const Value.absent(),
                Value<String?> distributorName = const Value.absent(),
                Value<String?> distributorBillNo = const Value.absent(),
                Value<String?> productAddedTime = const Value.absent(),
                required String updatedAt,
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicinesCompanion.insert(
                guid: guid,
                name: name,
                batchNo: batchNo,
                expiryDate: expiryDate,
                qty: qty,
                purchasePrice: purchasePrice,
                sellingPrice: sellingPrice,
                gstPercent: gstPercent,
                hsnCode: hsnCode,
                distributorName: distributorName,
                distributorBillNo: distributorBillNo,
                productAddedTime: productAddedTime,
                updatedAt: updatedAt,
                synced: synced,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedicinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicinesTable,
      Medicine,
      $$MedicinesTableFilterComposer,
      $$MedicinesTableOrderingComposer,
      $$MedicinesTableAnnotationComposer,
      $$MedicinesTableCreateCompanionBuilder,
      $$MedicinesTableUpdateCompanionBuilder,
      (Medicine, BaseReferences<_$AppDatabase, $MedicinesTable, Medicine>),
      Medicine,
      PrefetchHooks Function()
    >;
typedef $$SalesTableCreateCompanionBuilder =
    SalesCompanion Function({
      required String guid,
      required String invoiceNo,
      required String saleDateTime,
      Value<String?> customerName,
      required double total,
      required double discount,
      required double netAmount,
      required String paymentMode,
      required String updatedAt,
      Value<bool> synced,
      Value<int> rowid,
    });
typedef $$SalesTableUpdateCompanionBuilder =
    SalesCompanion Function({
      Value<String> guid,
      Value<String> invoiceNo,
      Value<String> saleDateTime,
      Value<String?> customerName,
      Value<double> total,
      Value<double> discount,
      Value<double> netAmount,
      Value<String> paymentMode,
      Value<String> updatedAt,
      Value<bool> synced,
      Value<int> rowid,
    });

class $$SalesTableFilterComposer extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceNo => $composableBuilder(
    column: $table.invoiceNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleDateTime => $composableBuilder(
    column: $table.saleDateTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get netAmount => $composableBuilder(
    column: $table.netAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SalesTableOrderingComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceNo => $composableBuilder(
    column: $table.invoiceNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleDateTime => $composableBuilder(
    column: $table.saleDateTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get netAmount => $composableBuilder(
    column: $table.netAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get guid =>
      $composableBuilder(column: $table.guid, builder: (column) => column);

  GeneratedColumn<String> get invoiceNo =>
      $composableBuilder(column: $table.invoiceNo, builder: (column) => column);

  GeneratedColumn<String> get saleDateTime => $composableBuilder(
    column: $table.saleDateTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<double> get discount =>
      $composableBuilder(column: $table.discount, builder: (column) => column);

  GeneratedColumn<double> get netAmount =>
      $composableBuilder(column: $table.netAmount, builder: (column) => column);

  GeneratedColumn<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$SalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalesTable,
          Sale,
          $$SalesTableFilterComposer,
          $$SalesTableOrderingComposer,
          $$SalesTableAnnotationComposer,
          $$SalesTableCreateCompanionBuilder,
          $$SalesTableUpdateCompanionBuilder,
          (Sale, BaseReferences<_$AppDatabase, $SalesTable, Sale>),
          Sale,
          PrefetchHooks Function()
        > {
  $$SalesTableTableManager(_$AppDatabase db, $SalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> guid = const Value.absent(),
                Value<String> invoiceNo = const Value.absent(),
                Value<String> saleDateTime = const Value.absent(),
                Value<String?> customerName = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<double> discount = const Value.absent(),
                Value<double> netAmount = const Value.absent(),
                Value<String> paymentMode = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalesCompanion(
                guid: guid,
                invoiceNo: invoiceNo,
                saleDateTime: saleDateTime,
                customerName: customerName,
                total: total,
                discount: discount,
                netAmount: netAmount,
                paymentMode: paymentMode,
                updatedAt: updatedAt,
                synced: synced,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String guid,
                required String invoiceNo,
                required String saleDateTime,
                Value<String?> customerName = const Value.absent(),
                required double total,
                required double discount,
                required double netAmount,
                required String paymentMode,
                required String updatedAt,
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalesCompanion.insert(
                guid: guid,
                invoiceNo: invoiceNo,
                saleDateTime: saleDateTime,
                customerName: customerName,
                total: total,
                discount: discount,
                netAmount: netAmount,
                paymentMode: paymentMode,
                updatedAt: updatedAt,
                synced: synced,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalesTable,
      Sale,
      $$SalesTableFilterComposer,
      $$SalesTableOrderingComposer,
      $$SalesTableAnnotationComposer,
      $$SalesTableCreateCompanionBuilder,
      $$SalesTableUpdateCompanionBuilder,
      (Sale, BaseReferences<_$AppDatabase, $SalesTable, Sale>),
      Sale,
      PrefetchHooks Function()
    >;
typedef $$SaleItemsTableCreateCompanionBuilder =
    SaleItemsCompanion Function({
      required String guid,
      required String saleGuid,
      required String medicineGuid,
      required String hsnCode,
      required int qty,
      required double price,
      required double gst,
      required double total,
      required String updatedAt,
      Value<bool> synced,
      Value<int> rowid,
    });
typedef $$SaleItemsTableUpdateCompanionBuilder =
    SaleItemsCompanion Function({
      Value<String> guid,
      Value<String> saleGuid,
      Value<String> medicineGuid,
      Value<String> hsnCode,
      Value<int> qty,
      Value<double> price,
      Value<double> gst,
      Value<double> total,
      Value<String> updatedAt,
      Value<bool> synced,
      Value<int> rowid,
    });

class $$SaleItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleGuid => $composableBuilder(
    column: $table.saleGuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicineGuid => $composableBuilder(
    column: $table.medicineGuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hsnCode => $composableBuilder(
    column: $table.hsnCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gst => $composableBuilder(
    column: $table.gst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SaleItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleGuid => $composableBuilder(
    column: $table.saleGuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicineGuid => $composableBuilder(
    column: $table.medicineGuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hsnCode => $composableBuilder(
    column: $table.hsnCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gst => $composableBuilder(
    column: $table.gst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SaleItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get guid =>
      $composableBuilder(column: $table.guid, builder: (column) => column);

  GeneratedColumn<String> get saleGuid =>
      $composableBuilder(column: $table.saleGuid, builder: (column) => column);

  GeneratedColumn<String> get medicineGuid => $composableBuilder(
    column: $table.medicineGuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hsnCode =>
      $composableBuilder(column: $table.hsnCode, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<double> get gst =>
      $composableBuilder(column: $table.gst, builder: (column) => column);

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$SaleItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleItemsTable,
          SaleItem,
          $$SaleItemsTableFilterComposer,
          $$SaleItemsTableOrderingComposer,
          $$SaleItemsTableAnnotationComposer,
          $$SaleItemsTableCreateCompanionBuilder,
          $$SaleItemsTableUpdateCompanionBuilder,
          (SaleItem, BaseReferences<_$AppDatabase, $SaleItemsTable, SaleItem>),
          SaleItem,
          PrefetchHooks Function()
        > {
  $$SaleItemsTableTableManager(_$AppDatabase db, $SaleItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> guid = const Value.absent(),
                Value<String> saleGuid = const Value.absent(),
                Value<String> medicineGuid = const Value.absent(),
                Value<String> hsnCode = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<double> price = const Value.absent(),
                Value<double> gst = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SaleItemsCompanion(
                guid: guid,
                saleGuid: saleGuid,
                medicineGuid: medicineGuid,
                hsnCode: hsnCode,
                qty: qty,
                price: price,
                gst: gst,
                total: total,
                updatedAt: updatedAt,
                synced: synced,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String guid,
                required String saleGuid,
                required String medicineGuid,
                required String hsnCode,
                required int qty,
                required double price,
                required double gst,
                required double total,
                required String updatedAt,
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SaleItemsCompanion.insert(
                guid: guid,
                saleGuid: saleGuid,
                medicineGuid: medicineGuid,
                hsnCode: hsnCode,
                qty: qty,
                price: price,
                gst: gst,
                total: total,
                updatedAt: updatedAt,
                synced: synced,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SaleItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleItemsTable,
      SaleItem,
      $$SaleItemsTableFilterComposer,
      $$SaleItemsTableOrderingComposer,
      $$SaleItemsTableAnnotationComposer,
      $$SaleItemsTableCreateCompanionBuilder,
      $$SaleItemsTableUpdateCompanionBuilder,
      (SaleItem, BaseReferences<_$AppDatabase, $SaleItemsTable, SaleItem>),
      SaleItem,
      PrefetchHooks Function()
    >;
typedef $$SyncQueueTableCreateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> id,
      required String syncTable,
      required String rowGuid,
      required String operation,
      required String payload,
      Value<bool> synced,
      required String timestamp,
    });
typedef $$SyncQueueTableUpdateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> id,
      Value<String> syncTable,
      Value<String> rowGuid,
      Value<String> operation,
      Value<String> payload,
      Value<bool> synced,
      Value<String> timestamp,
    });

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncTable => $composableBuilder(
    column: $table.syncTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rowGuid => $composableBuilder(
    column: $table.rowGuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncTable => $composableBuilder(
    column: $table.syncTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rowGuid => $composableBuilder(
    column: $table.rowGuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncTable =>
      $composableBuilder(column: $table.syncTable, builder: (column) => column);

  GeneratedColumn<String> get rowGuid =>
      $composableBuilder(column: $table.rowGuid, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  GeneratedColumn<String> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueData,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueData,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
          ),
          SyncQueueData,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> syncTable = const Value.absent(),
                Value<String> rowGuid = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<String> timestamp = const Value.absent(),
              }) => SyncQueueCompanion(
                id: id,
                syncTable: syncTable,
                rowGuid: rowGuid,
                operation: operation,
                payload: payload,
                synced: synced,
                timestamp: timestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String syncTable,
                required String rowGuid,
                required String operation,
                required String payload,
                Value<bool> synced = const Value.absent(),
                required String timestamp,
              }) => SyncQueueCompanion.insert(
                id: id,
                syncTable: syncTable,
                rowGuid: rowGuid,
                operation: operation,
                payload: payload,
                synced: synced,
                timestamp: timestamp,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueData,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueData,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
      ),
      SyncQueueData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MedicinesTableTableManager get medicines =>
      $$MedicinesTableTableManager(_db, _db.medicines);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db, _db.sales);
  $$SaleItemsTableTableManager get saleItems =>
      $$SaleItemsTableTableManager(_db, _db.saleItems);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
}
