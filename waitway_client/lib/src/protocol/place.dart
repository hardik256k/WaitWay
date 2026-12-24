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

/// A physical location or service counter tracked by WaitWay.
abstract class Place
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Place._({
    this.id,
    required this.slug,
    required this.name,
    required this.categoryId,
    required this.serviceType,
    required this.addressArea,
    required this.city,
    required this.description,
    required this.operatingHours,
    required this.isDemoData,
    required this.createdAt,
  });

  factory Place({
    int? id,
    required String slug,
    required String name,
    required int categoryId,
    required String serviceType,
    required String addressArea,
    required String city,
    required String description,
    required String operatingHours,
    required bool isDemoData,
    required DateTime createdAt,
  }) = _PlaceImpl;

  factory Place.fromJson(Map<String, dynamic> jsonSerialization) {
    return Place(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      categoryId: jsonSerialization['categoryId'] as int,
      serviceType: jsonSerialization['serviceType'] as String,
      addressArea: jsonSerialization['addressArea'] as String,
      city: jsonSerialization['city'] as String,
      description: jsonSerialization['description'] as String,
      operatingHours: jsonSerialization['operatingHours'] as String,
      isDemoData: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isDemoData'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String name;

  int categoryId;

  String serviceType;

  String addressArea;

  String city;

  String description;

  String operatingHours;

  bool isDemoData;

  DateTime createdAt;

  /// Returns a shallow copy of this [Place]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Place copyWith({
    int? id,
    String? slug,
    String? name,
    int? categoryId,
    String? serviceType,
    String? addressArea,
    String? city,
    String? description,
    String? operatingHours,
    bool? isDemoData,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Place',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'categoryId': categoryId,
      'serviceType': serviceType,
      'addressArea': addressArea,
      'city': city,
      'description': description,
      'operatingHours': operatingHours,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Place',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'categoryId': categoryId,
      'serviceType': serviceType,
      'addressArea': addressArea,
      'city': city,
      'description': description,
      'operatingHours': operatingHours,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlaceImpl extends Place {
  _PlaceImpl({
    int? id,
    required String slug,
    required String name,
    required int categoryId,
    required String serviceType,
    required String addressArea,
    required String city,
    required String description,
    required String operatingHours,
    required bool isDemoData,
    required DateTime createdAt,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         categoryId: categoryId,
         serviceType: serviceType,
         addressArea: addressArea,
         city: city,
         description: description,
         operatingHours: operatingHours,
         isDemoData: isDemoData,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Place]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Place copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    int? categoryId,
    String? serviceType,
    String? addressArea,
    String? city,
    String? description,
    String? operatingHours,
    bool? isDemoData,
    DateTime? createdAt,
  }) {
    return Place(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      serviceType: serviceType ?? this.serviceType,
      addressArea: addressArea ?? this.addressArea,
      city: city ?? this.city,
      description: description ?? this.description,
      operatingHours: operatingHours ?? this.operatingHours,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
