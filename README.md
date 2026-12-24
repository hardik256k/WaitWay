# WaitWay

**Know the wait. Plan your day.**

WaitWay helps people avoid unnecessary queues through crowd reports, estimated waiting times and smarter visit timing.

## Demo

Explore six sectors, search and filter locations, open a place to see its recent estimate and comparable alternatives, submit a quick report, or record a timed visit. The staff view is a demonstration workflow. Locations and seeded observations are fictional and labelled as demo data.

Crowd-only reports never generate a numeric wait. Numeric estimates use recent observations with recency weighting. Older observations become stale after 90 minutes. Historical suggestions require enough measured observations.

## Interface and demo features

- Rose and charcoal glass surfaces, supplied WaitWay logo, animated queue waves, route stops, a hanging spider, floating cards, logo and page reveals, and hover shimmer. Motion respects the device's reduced-motion setting.
- Homepage search with sector and area filters and shortest-wait sorting across six sectors.
- Place details with an animated estimated-wait counter, a 45-second refresh, historical best-time recommendations, comparable alternatives, and a session-only Smart Visit Journey.
- A guided WaitWay Assistant answers supported place and sector questions using the current dataset. It does not call an external language model.
- Quick reports, a queue timer, and a staff demo update flow.
- Full-screen login and signup preview with a local demo profile. Email delivery and OTP verification are not connected.

Use **Refresh demo samples** on the homepage to add clearly labelled fictional observations when the seeded examples have aged out. Repeated refreshes within 90 minutes leave recent samples alone. Sample estimates are illustrative and do not describe real venues.

## Architecture

- `waitway_flutter` — responsive Flutter web interface
- `waitway_server` — Serverpod endpoints, PostgreSQL persistence, seed data and estimation services
- `waitway_client` — generated Dart client
- `waitway_server/migrations` — database migrations

## Local development

Install compatible Flutter and Dart SDKs and the Serverpod CLI. This project uses Serverpod 4.2.0 and Dart 3.12.2 or newer.

```sh
dart pub global activate serverpod_cli 4.2.0
dart pub get
cd waitway_server
serverpod generate
serverpod start
```

The development configuration uses Serverpod's embedded PostgreSQL. Open the web URL printed by the runner. Alternatively, build the web app and run the server directly from the repository root:

```sh
cd waitway_flutter
flutter build web --output ../waitway_server/web/app
cd ../waitway_server
dart bin/main.dart --apply-migrations
```

The default local web address is http://localhost:8082. The API runs on port 8080. Demo data is seeded on startup.

## Checks

```sh
cd waitway_server
dart analyze
dart test
cd ../waitway_flutter
flutter analyze
flutter test
```

## Serverpod Cloud

Follow the [official deployment guide](https://docs.serverpod.dev/get-started/deployment). From the server package, run `serverpod cloud launch` and follow the account and project prompts. The CLI can configure pre-deploy scripts, including the Flutter web build defined in the server pubspec. Check the deployment output for the web URL and verify that the dashboard loads and a report persists before submitting the Serverpod Cloud URL.

The web build directory is intentionally excluded from Git. Build it locally for local serving or let the Cloud pre-deploy script build it. Keep the generated migration files in version control.

## Hackathon submission

Submit the live Serverpod Cloud URL through the official form and the required presentation through Unstop. The presentation may contain up to seven slides.

## Scope

This is a hackathon demonstration. Staff updates are a demo workflow and do not represent verified staff enrollment. Real deployments need participating venues and enough recent reports to produce useful estimates.
