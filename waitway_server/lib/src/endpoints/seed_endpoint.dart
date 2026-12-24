import 'package:serverpod/serverpod.dart';

import '../services/demo_seed_service.dart';

/// Endpoint for idempotently seeding WaitWay's fictional demo data.
class SeedEndpoint extends Endpoint {
  final DemoSeedService _seedService = const DemoSeedService();

  /// Seeds demo categories, places, and sample reports if missing.
  Future<Map<String, int>> seedDemoData(Session session) {
    return _seedService.seedIfNeeded(session);
  }
}
