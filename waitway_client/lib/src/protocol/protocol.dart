/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:waitway_client/src/protocol/category.dart' as _icsbefs3;
import 'package:waitway_client/src/protocol/place_summary.dart' as _ia7aqjud;
import 'package:waitway_client/src/protocol/queue_report.dart' as _iivnj3kg;
import 'package:waitway_client/src/protocol/smart_alternative.dart'
    as _i2rvldy7;
import 'category.dart' as _issw2w8j;
import 'category_overview.dart' as _ict9k8uv;
import 'crowd_level.dart' as _i8tr1avk;
import 'estimate_status.dart' as _i3t4a52c;
import 'historical_bucket.dart' as _iz3gcahb;
import 'historical_summary.dart' as _iwwgt2nr;
import 'home_dashboard_data.dart' as _iiaz0g4c;
import 'place.dart' as _isaqapjx;
import 'place_detail.dart' as _i3w85iyg;
import 'place_summary.dart' as _ii5fgyds;
import 'queue_report.dart' as _io1z3de0;
import 'report_source.dart' as _iv92j06e;
import 'smart_alternative.dart' as _ia0fz18a;
import 'wait_estimate.dart' as _i31dw9a8;
export 'category.dart';
export 'category_overview.dart';
export 'crowd_level.dart';
export 'estimate_status.dart';
export 'historical_bucket.dart';
export 'historical_summary.dart';
export 'home_dashboard_data.dart';
export 'place.dart';
export 'place_detail.dart';
export 'place_summary.dart';
export 'queue_report.dart';
export 'report_source.dart';
export 'smart_alternative.dart';
export 'wait_estimate.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_issw2w8j.Category>,
          _isc.getType<_ict9k8uv.CategoryOverview>,
          _isc.getType<_i8tr1avk.CrowdLevel>,
          _isc.getType<_i3t4a52c.EstimateStatus>,
          _isc.getType<_iz3gcahb.HistoricalBucket>,
          _isc.getType<_iwwgt2nr.HistoricalSummary>,
          _isc.getType<_iiaz0g4c.HomeDashboardData>,
          _isc.getType<_isaqapjx.Place>,
          _isc.getType<_i3w85iyg.PlaceDetail>,
          _isc.getType<_ii5fgyds.PlaceSummary>,
          _isc.getType<_io1z3de0.QueueReport>,
          _isc.getType<_iv92j06e.ReportSource>,
          _isc.getType<_ia0fz18a.SmartAlternative>,
          _isc.getType<_i31dw9a8.WaitEstimate>,
          _isc.getType<_issw2w8j.Category?>,
          _isc.getType<_ict9k8uv.CategoryOverview?>,
          _isc.getType<_i8tr1avk.CrowdLevel?>,
          _isc.getType<_i3t4a52c.EstimateStatus?>,
          _isc.getType<_iz3gcahb.HistoricalBucket?>,
          _isc.getType<_iwwgt2nr.HistoricalSummary?>,
          _isc.getType<_iiaz0g4c.HomeDashboardData?>,
          _isc.getType<_isaqapjx.Place?>,
          _isc.getType<_i3w85iyg.PlaceDetail?>,
          _isc.getType<_ii5fgyds.PlaceSummary?>,
          _isc.getType<_io1z3de0.QueueReport?>,
          _isc.getType<_iv92j06e.ReportSource?>,
          _isc.getType<_ia0fz18a.SmartAlternative?>,
          _isc.getType<_i31dw9a8.WaitEstimate?>,
          _isc.getType<List<_iz3gcahb.HistoricalBucket>>,
          _isc.getType<List<_ict9k8uv.CategoryOverview>>,
          _isc.getType<List<_ii5fgyds.PlaceSummary>>,
          _isc.getType<List<_io1z3de0.QueueReport>>,
          _isc.getType<List<_ia0fz18a.SmartAlternative>>,
          _isc.getType<List<_icsbefs3.Category>>,
          _isc.getType<List<_ia7aqjud.PlaceSummary>>,
          _isc.getType<List<_i2rvldy7.SmartAlternative>>,
          _isc.getType<List<_iivnj3kg.QueueReport>>,
          _isc.getType<Map<String, int>>,
        ],
        modules: const [],
        classNames: const [
          'Category',
          'CategoryOverview',
          'CrowdLevel',
          'EstimateStatus',
          'HistoricalBucket',
          'HistoricalSummary',
          'HomeDashboardData',
          'Place',
          'PlaceDetail',
          'PlaceSummary',
          'QueueReport',
          'ReportSource',
          'SmartAlternative',
          'WaitEstimate',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _issw2w8j.Category) {
      return _issw2w8j.Category.fromJson(data) as T;
    }
    if (t == _ict9k8uv.CategoryOverview) {
      return _ict9k8uv.CategoryOverview.fromJson(data) as T;
    }
    if (t == _i8tr1avk.CrowdLevel) {
      return _i8tr1avk.CrowdLevel.fromJson(data) as T;
    }
    if (t == _i3t4a52c.EstimateStatus) {
      return _i3t4a52c.EstimateStatus.fromJson(data) as T;
    }
    if (t == _iz3gcahb.HistoricalBucket) {
      return _iz3gcahb.HistoricalBucket.fromJson(data) as T;
    }
    if (t == _iwwgt2nr.HistoricalSummary) {
      return _iwwgt2nr.HistoricalSummary.fromJson(data) as T;
    }
    if (t == _iiaz0g4c.HomeDashboardData) {
      return _iiaz0g4c.HomeDashboardData.fromJson(data) as T;
    }
    if (t == _isaqapjx.Place) {
      return _isaqapjx.Place.fromJson(data) as T;
    }
    if (t == _i3w85iyg.PlaceDetail) {
      return _i3w85iyg.PlaceDetail.fromJson(data) as T;
    }
    if (t == _ii5fgyds.PlaceSummary) {
      return _ii5fgyds.PlaceSummary.fromJson(data) as T;
    }
    if (t == _io1z3de0.QueueReport) {
      return _io1z3de0.QueueReport.fromJson(data) as T;
    }
    if (t == _iv92j06e.ReportSource) {
      return _iv92j06e.ReportSource.fromJson(data) as T;
    }
    if (t == _ia0fz18a.SmartAlternative) {
      return _ia0fz18a.SmartAlternative.fromJson(data) as T;
    }
    if (t == _i31dw9a8.WaitEstimate) {
      return _i31dw9a8.WaitEstimate.fromJson(data) as T;
    }
    if (t == _isc.getType<_issw2w8j.Category?>()) {
      return (data != null ? _issw2w8j.Category.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ict9k8uv.CategoryOverview?>()) {
      return (data != null ? _ict9k8uv.CategoryOverview.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8tr1avk.CrowdLevel?>()) {
      return (data != null ? _i8tr1avk.CrowdLevel.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3t4a52c.EstimateStatus?>()) {
      return (data != null ? _i3t4a52c.EstimateStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iz3gcahb.HistoricalBucket?>()) {
      return (data != null ? _iz3gcahb.HistoricalBucket.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwwgt2nr.HistoricalSummary?>()) {
      return (data != null ? _iwwgt2nr.HistoricalSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iiaz0g4c.HomeDashboardData?>()) {
      return (data != null ? _iiaz0g4c.HomeDashboardData.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isaqapjx.Place?>()) {
      return (data != null ? _isaqapjx.Place.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3w85iyg.PlaceDetail?>()) {
      return (data != null ? _i3w85iyg.PlaceDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii5fgyds.PlaceSummary?>()) {
      return (data != null ? _ii5fgyds.PlaceSummary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_io1z3de0.QueueReport?>()) {
      return (data != null ? _io1z3de0.QueueReport.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iv92j06e.ReportSource?>()) {
      return (data != null ? _iv92j06e.ReportSource.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia0fz18a.SmartAlternative?>()) {
      return (data != null ? _ia0fz18a.SmartAlternative.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i31dw9a8.WaitEstimate?>()) {
      return (data != null ? _i31dw9a8.WaitEstimate.fromJson(data) : null) as T;
    }
    if (t == List<_iz3gcahb.HistoricalBucket>) {
      return (data as List)
              .map((e) => deserialize<_iz3gcahb.HistoricalBucket>(e))
              .toList()
          as T;
    }
    if (t == List<_ict9k8uv.CategoryOverview>) {
      return (data as List)
              .map((e) => deserialize<_ict9k8uv.CategoryOverview>(e))
              .toList()
          as T;
    }
    if (t == List<_ii5fgyds.PlaceSummary>) {
      return (data as List)
              .map((e) => deserialize<_ii5fgyds.PlaceSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_io1z3de0.QueueReport>) {
      return (data as List)
              .map((e) => deserialize<_io1z3de0.QueueReport>(e))
              .toList()
          as T;
    }
    if (t == List<_ia0fz18a.SmartAlternative>) {
      return (data as List)
              .map((e) => deserialize<_ia0fz18a.SmartAlternative>(e))
              .toList()
          as T;
    }
    if (t == List<_icsbefs3.Category>) {
      return (data as List)
              .map((e) => deserialize<_icsbefs3.Category>(e))
              .toList()
          as T;
    }
    if (t == List<_ia7aqjud.PlaceSummary>) {
      return (data as List)
              .map((e) => deserialize<_ia7aqjud.PlaceSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_i2rvldy7.SmartAlternative>) {
      return (data as List)
              .map((e) => deserialize<_i2rvldy7.SmartAlternative>(e))
              .toList()
          as T;
    }
    if (t == List<_iivnj3kg.QueueReport>) {
      return (data as List)
              .map((e) => deserialize<_iivnj3kg.QueueReport>(e))
              .toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _issw2w8j.Category => 'Category',
      _ict9k8uv.CategoryOverview => 'CategoryOverview',
      _i8tr1avk.CrowdLevel => 'CrowdLevel',
      _i3t4a52c.EstimateStatus => 'EstimateStatus',
      _iz3gcahb.HistoricalBucket => 'HistoricalBucket',
      _iwwgt2nr.HistoricalSummary => 'HistoricalSummary',
      _iiaz0g4c.HomeDashboardData => 'HomeDashboardData',
      _isaqapjx.Place => 'Place',
      _i3w85iyg.PlaceDetail => 'PlaceDetail',
      _ii5fgyds.PlaceSummary => 'PlaceSummary',
      _io1z3de0.QueueReport => 'QueueReport',
      _iv92j06e.ReportSource => 'ReportSource',
      _ia0fz18a.SmartAlternative => 'SmartAlternative',
      _i31dw9a8.WaitEstimate => 'WaitEstimate',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('waitway.', '');
    }

    switch (data) {
      case _issw2w8j.Category():
        return 'Category';
      case _ict9k8uv.CategoryOverview():
        return 'CategoryOverview';
      case _i8tr1avk.CrowdLevel():
        return 'CrowdLevel';
      case _i3t4a52c.EstimateStatus():
        return 'EstimateStatus';
      case _iz3gcahb.HistoricalBucket():
        return 'HistoricalBucket';
      case _iwwgt2nr.HistoricalSummary():
        return 'HistoricalSummary';
      case _iiaz0g4c.HomeDashboardData():
        return 'HomeDashboardData';
      case _isaqapjx.Place():
        return 'Place';
      case _i3w85iyg.PlaceDetail():
        return 'PlaceDetail';
      case _ii5fgyds.PlaceSummary():
        return 'PlaceSummary';
      case _io1z3de0.QueueReport():
        return 'QueueReport';
      case _iv92j06e.ReportSource():
        return 'ReportSource';
      case _ia0fz18a.SmartAlternative():
        return 'SmartAlternative';
      case _i31dw9a8.WaitEstimate():
        return 'WaitEstimate';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Category') {
      return deserialize<_issw2w8j.Category>(data['data']);
    }
    if (dataClassName == 'CategoryOverview') {
      return deserialize<_ict9k8uv.CategoryOverview>(data['data']);
    }
    if (dataClassName == 'CrowdLevel') {
      return deserialize<_i8tr1avk.CrowdLevel>(data['data']);
    }
    if (dataClassName == 'EstimateStatus') {
      return deserialize<_i3t4a52c.EstimateStatus>(data['data']);
    }
    if (dataClassName == 'HistoricalBucket') {
      return deserialize<_iz3gcahb.HistoricalBucket>(data['data']);
    }
    if (dataClassName == 'HistoricalSummary') {
      return deserialize<_iwwgt2nr.HistoricalSummary>(data['data']);
    }
    if (dataClassName == 'HomeDashboardData') {
      return deserialize<_iiaz0g4c.HomeDashboardData>(data['data']);
    }
    if (dataClassName == 'Place') {
      return deserialize<_isaqapjx.Place>(data['data']);
    }
    if (dataClassName == 'PlaceDetail') {
      return deserialize<_i3w85iyg.PlaceDetail>(data['data']);
    }
    if (dataClassName == 'PlaceSummary') {
      return deserialize<_ii5fgyds.PlaceSummary>(data['data']);
    }
    if (dataClassName == 'QueueReport') {
      return deserialize<_io1z3de0.QueueReport>(data['data']);
    }
    if (dataClassName == 'ReportSource') {
      return deserialize<_iv92j06e.ReportSource>(data['data']);
    }
    if (dataClassName == 'SmartAlternative') {
      return deserialize<_ia0fz18a.SmartAlternative>(data['data']);
    }
    if (dataClassName == 'WaitEstimate') {
      return deserialize<_i31dw9a8.WaitEstimate>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'waitway';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
