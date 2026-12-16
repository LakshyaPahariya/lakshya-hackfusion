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

abstract class CalorieGoal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CalorieGoal._({
    this.id,
    required this.dailyGoal,
  });

  factory CalorieGoal({
    int? id,
    required int dailyGoal,
  }) = _CalorieGoalImpl;

  factory CalorieGoal.fromJson(Map<String, dynamic> jsonSerialization) {
    return CalorieGoal(
      id: jsonSerialization['id'] as int?,
      dailyGoal: jsonSerialization['dailyGoal'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int dailyGoal;

  /// Returns a shallow copy of this [CalorieGoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalorieGoal copyWith({
    int? id,
    int? dailyGoal,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CalorieGoal',
      if (id != null) 'id': id,
      'dailyGoal': dailyGoal,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CalorieGoal',
      if (id != null) 'id': id,
      'dailyGoal': dailyGoal,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalorieGoalImpl extends CalorieGoal {
  _CalorieGoalImpl({
    int? id,
    required int dailyGoal,
  }) : super._(
         id: id,
         dailyGoal: dailyGoal,
       );

  /// Returns a shallow copy of this [CalorieGoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalorieGoal copyWith({
    Object? id = _Undefined,
    int? dailyGoal,
  }) {
    return CalorieGoal(
      id: id is int? ? id : this.id,
      dailyGoal: dailyGoal ?? this.dailyGoal,
    );
  }
}
