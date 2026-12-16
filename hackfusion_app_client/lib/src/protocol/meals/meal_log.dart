/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class MealLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MealLog._({
    this.id,
    required this.name,
    required this.calories,
    required this.mealType,
    required this.createdAt,
  });

  factory MealLog({
    int? id,
    required String name,
    required int calories,
    required String mealType,
    required DateTime createdAt,
  }) = _MealLogImpl;

  factory MealLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return MealLog(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      calories: jsonSerialization['calories'] as int,
      mealType: jsonSerialization['mealType'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  int calories;

  String mealType;

  DateTime createdAt;

  /// Returns a shallow copy of this [MealLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MealLog copyWith({
    int? id,
    String? name,
    int? calories,
    String? mealType,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MealLog',
      if (id != null) 'id': id,
      'name': name,
      'calories': calories,
      'mealType': mealType,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MealLog',
      if (id != null) 'id': id,
      'name': name,
      'calories': calories,
      'mealType': mealType,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MealLogImpl extends MealLog {
  _MealLogImpl({
    int? id,
    required String name,
    required int calories,
    required String mealType,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         calories: calories,
         mealType: mealType,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MealLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MealLog copyWith({
    Object? id = _Undefined,
    String? name,
    int? calories,
    String? mealType,
    DateTime? createdAt,
  }) {
    return MealLog(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      calories: calories ?? this.calories,
      mealType: mealType ?? this.mealType,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
