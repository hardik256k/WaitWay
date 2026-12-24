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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:waitway_server/src/generated/crowd_level.dart' as _iyhl7601;
import '../endpoints/place_endpoint.dart' as _ilyqdzjc;
import '../endpoints/report_endpoint.dart' as _i90z2r7i;
import '../endpoints/seed_endpoint.dart' as _i8h1zywb;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'place': _ilyqdzjc.PlaceEndpoint()
        ..initialize(
          server,
          'place',
          null,
        ),
      'report': _i90z2r7i.ReportEndpoint()
        ..initialize(
          server,
          'report',
          null,
        ),
      'seed': _i8h1zywb.SeedEndpoint()
        ..initialize(
          server,
          'seed',
          null,
        ),
    };
    connectors['place'] = _is.EndpointConnector(
      name: 'place',
      endpoint: endpoints['place']!,
      methodConnectors: {
        'refreshDemoSamples': _is.MethodConnector(
          name: 'refreshDemoSamples',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .refreshDemoSamples(session),
        ),
        'getHomeDashboard': _is.MethodConnector(
          name: 'getHomeDashboard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .getHomeDashboard(session),
        ),
        'getCategories': _is.MethodConnector(
          name: 'getCategories',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .getCategories(session),
        ),
        'listPlaces': _is.MethodConnector(
          name: 'listPlaces',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'categorySlug': _is.ParameterDescription(
              name: 'categorySlug',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sortBy': _is.ParameterDescription(
              name: 'sortBy',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['place'] as _ilyqdzjc.PlaceEndpoint).listPlaces(
                    session,
                    query: params['query'],
                    categorySlug: params['categorySlug'],
                    sortBy: params['sortBy'],
                  ),
        ),
        'searchPlaces': _is.MethodConnector(
          name: 'searchPlaces',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'categorySlug': _is.ParameterDescription(
              name: 'categorySlug',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sortBy': _is.ParameterDescription(
              name: 'sortBy',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['place'] as _ilyqdzjc.PlaceEndpoint).searchPlaces(
                    session,
                    params['query'],
                    categorySlug: params['categorySlug'],
                    sortBy: params['sortBy'],
                  ),
        ),
        'getPlaceDetails': _is.MethodConnector(
          name: 'getPlaceDetails',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'timezoneOffsetMinutes': _is.ParameterDescription(
              name: 'timezoneOffsetMinutes',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .getPlaceDetails(
                    session,
                    params['placeId'],
                    timezoneOffsetMinutes: params['timezoneOffsetMinutes'],
                  ),
        ),
        'findAlternatives': _is.MethodConnector(
          name: 'findAlternatives',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .findAlternatives(
                    session,
                    params['placeId'],
                  ),
        ),
      },
    );
    connectors['report'] = _is.EndpointConnector(
      name: 'report',
      endpoint: endpoints['report']!,
      methodConnectors: {
        'submitQuickReport': _is.MethodConnector(
          name: 'submitQuickReport',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'crowdLevel': _is.ParameterDescription(
              name: 'crowdLevel',
              type: _is.getType<_iyhl7601.CrowdLevel>(),
              nullable: false,
            ),
            'observedMinutes': _is.ParameterDescription(
              name: 'observedMinutes',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .submitQuickReport(
                    session,
                    params['placeId'],
                    params['crowdLevel'],
                    observedMinutes: params['observedMinutes'],
                    note: params['note'],
                  ),
        ),
        'submitTimedReport': _is.MethodConnector(
          name: 'submitTimedReport',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'elapsedSeconds': _is.ParameterDescription(
              name: 'elapsedSeconds',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'crowdLevel': _is.ParameterDescription(
              name: 'crowdLevel',
              type: _is.getType<_iyhl7601.CrowdLevel>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .submitTimedReport(
                    session,
                    params['placeId'],
                    params['elapsedSeconds'],
                    params['crowdLevel'],
                    note: params['note'],
                  ),
        ),
        'submitStaffUpdate': _is.MethodConnector(
          name: 'submitStaffUpdate',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'crowdLevel': _is.ParameterDescription(
              name: 'crowdLevel',
              type: _is.getType<_iyhl7601.CrowdLevel>(),
              nullable: false,
            ),
            'estimatedWaitMinutes': _is.ParameterDescription(
              name: 'estimatedWaitMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .submitStaffUpdate(
                    session,
                    params['placeId'],
                    params['crowdLevel'],
                    params['estimatedWaitMinutes'],
                    note: params['note'],
                  ),
        ),
        'getWaitEstimate': _is.MethodConnector(
          name: 'getWaitEstimate',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .getWaitEstimate(
                    session,
                    params['placeId'],
                  ),
        ),
        'getHistoricalSummary': _is.MethodConnector(
          name: 'getHistoricalSummary',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'timezoneOffsetMinutes': _is.ParameterDescription(
              name: 'timezoneOffsetMinutes',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .getHistoricalSummary(
                    session,
                    params['placeId'],
                    timezoneOffsetMinutes: params['timezoneOffsetMinutes'],
                  ),
        ),
        'getRecentReports': _is.MethodConnector(
          name: 'getRecentReports',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .getRecentReports(
                    session,
                    params['placeId'],
                    limit: params['limit'],
                  ),
        ),
      },
    );
    connectors['seed'] = _is.EndpointConnector(
      name: 'seed',
      endpoint: endpoints['seed']!,
      methodConnectors: {
        'seedDemoData': _is.MethodConnector(
          name: 'seedDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['seed'] as _i8h1zywb.SeedEndpoint)
                  .seedDemoData(session),
        ),
      },
    );
  }
}
