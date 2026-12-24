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

/// One of the six service categories supported by WaitWay.
abstract class Category
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Category._({
    this.id,
    required this.slug,
    required this.name,
    required this.hindiName,
    required this.description,
    required this.iconKey,
    required this.sortOrder,
  });

  factory Category({
    int? id,
    required String slug,
    required String name,
    required String hindiName,
    required String description,
    required String iconKey,
    required int sortOrder,
  }) = _CategoryImpl;

  factory Category.fromJson(Map<String, dynamic> jsonSerialization) {
    return Category(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      hindiName: jsonSerialization['hindiName'] as String,
      description: jsonSerialization['description'] as String,
      iconKey: jsonSerialization['iconKey'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String name;

  String hindiName;

  String description;

  String iconKey;

  int sortOrder;

  /// Returns a shallow copy of this [Category]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Category copyWith({
    int? id,
    String? slug,
    String? name,
    String? hindiName,
    String? description,
    String? iconKey,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Category',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'hindiName': hindiName,
      'description': description,
      'iconKey': iconKey,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Category',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'hindiName': hindiName,
      'description': description,
      'iconKey': iconKey,
      'sortOrder': sortOrder,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CategoryImpl extends Category {
  _CategoryImpl({
    int? id,
    required String slug,
    required String name,
    required String hindiName,
    required String description,
    required String iconKey,
    required int sortOrder,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         hindiName: hindiName,
         description: description,
         iconKey: iconKey,
         sortOrder: sortOrder,
       );

  /// Returns a shallow copy of this [Category]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Category copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? hindiName,
    String? description,
    String? iconKey,
    int? sortOrder,
  }) {
    return Category(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      hindiName: hindiName ?? this.hindiName,
      description: description ?? this.description,
      iconKey: iconKey ?? this.iconKey,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
