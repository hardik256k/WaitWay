<div align="center">
  <img src="waitway_flutter/assets/waitway-logo.png" alt="WaitWay logo" width="88" />

  # WaitWay

  **Know the wait. Plan your day.**

  A queue discovery and visit-planning platform built with Flutter, Serverpod and PostgreSQL.

  [Live website](https://waitway.serverpod.space/) · [Source repository](https://github.com/hardik256k/WaitWay)
</div>

## Overview

WaitWay helps people decide when and where to visit a service counter. Visitors can compare recent wait estimates, check historical patterns, choose a visit time and share an observation after their visit.

Queues at clinics, canteens, banks and public offices often change throughout the day. Without recent information, people may arrive during a peak period or travel to a counter that cannot serve them quickly. WaitWay brings crowd signals and timed reports together to make those decisions easier.

## Explore the live demo

1. Open the [WaitWay website](https://waitway.serverpod.space/).
2. Search for a place or filter by category and area. Use **Shortest wait first** to compare recent estimates.
3. Open a location to see its estimated wait, report freshness, historical visit window and comparable alternatives.
4. Choose a visit time in **Smart Visit Journey**, or submit a **Quick Report** or **Queue Timer** measurement.
5. Try **WaitWay Assistant** from the navigation bar for questions such as “Which clinic has the shortest wait?”

The locations and seeded observations are fictional. If the sample reports have aged out, select **Refresh demo samples** on the homepage to add labelled fictional observations. Real reports submitted through the demo are stored in PostgreSQL.

## Features

| Feature | What it does |
| --- | --- |
| Place discovery | Search by place or service, filter by sector and area, and sort by estimated wait. |
| Wait estimates | Show a numeric estimate from recent timed reports, the observed range, freshness and confidence. |
| Quick reports | Let visitors share a crowd level in English or Hindi and optionally add observed minutes. |
| Queue timer | Record elapsed waiting time and submit the measurement to the location. |
| Best Time to Visit | Suggest a quieter historical window when enough timed observations are available. |
| Comparable alternatives | Surface locations offering the same service with a shorter recent estimate. |
| Smart Visit Journey | Guide visitors through Search, Check wait, Choose time, Visit and Share report. Plans last for the current session. |
| WaitWay Assistant | Answer supported place and sector questions using the current dataset and historical summaries. |
| Staff Demo | Demonstrate how a participating counter could publish an update. |
| Responsive interface | Use the rose-and-charcoal glass theme, animated queue pulse, route illustration and reduced-motion support on desktop and mobile. |

### Supported sectors

- Food and canteens
- Healthcare registration and diagnostic labs
- Banking service counters
- Government and public services
- Transport ticket counters
- Retail checkout

## How estimates work

- Timed observations contribute to a recency-weighted estimate. Recent measurements carry more weight.
- Crowd-only reports provide a crowd signal without inventing a numeric wait.
- Reports older than 90 minutes are considered stale for the current estimate. When no recent timed data is available, the wait is shown as unknown.
- Historical recommendations require at least six measured observations across three distinct hours of the day.
- The place detail view refreshes its data every 45 seconds. Estimates can change as new reports arrive.

These values are estimates based on reports, not a live count of people in a queue.

## Architecture

```mermaid
flowchart LR
    V[Visitor] --> F[Flutter web app]
    F --> C[Generated Dart client]
    C --> S[Serverpod endpoints]
    S --> E[Estimation and query services]
    E --> P[(PostgreSQL)]
```

| Package | Responsibility |
| --- | --- |
| [waitway_flutter](waitway_flutter/) | Responsive interface, navigation, reporting, visit planning and animations. |
| [waitway_client](waitway_client/) | Generated Dart models and client methods for Serverpod endpoints. |
| [waitway_server](waitway_server/) | Backend endpoints, estimation logic, demo seeding and web hosting. |
| [Database migrations](waitway_server/migrations/) | Versioned PostgreSQL schema changes. |

## Technology stack

- **Frontend** — Flutter and Dart
- **Backend** — Serverpod 4.2.0
- **Database** — PostgreSQL
- **Communication** — Serverpod generated Dart client
- **Hosting** — Serverpod Cloud

## Run locally

### Prerequisites

- Flutter with Dart 3.12.2 or newer
- Serverpod CLI 4.2.0
- Git

The development configuration uses Serverpod's embedded PostgreSQL. See the [Serverpod installation guide](https://docs.serverpod.dev/installation) for CLI setup.

### Start the app

From the repository root, install dependencies and generate the client and server code.

```sh
flutter pub get
dart pub global activate serverpod_cli 4.2.0
cd waitway_server
serverpod generate
```

To serve the Flutter web app from the local Serverpod server, build it and start the server.

```sh
cd ../waitway_flutter
flutter build web --output ../waitway_server/web/app
cd ../waitway_server
dart bin/main.dart --apply-migrations
```

Open [http://localhost:8082](http://localhost:8082/). The development API runs on port 8080. Demo locations and sample observations are seeded on startup.

## Testing

Run the backend checks from the server package.

```sh
cd waitway_server
dart analyze
dart test
```

Run the Flutter checks from the frontend package.

```sh
cd ../waitway_flutter
flutter analyze
flutter test
```

The test suite covers wait estimation, freshness, historical recommendations, endpoint behavior, and key UI flows.

## Deployment

The live project is hosted at [waitway.serverpod.space](https://waitway.serverpod.space/).

The Serverpod Cloud project is linked in [scloud.yaml](waitway_server/scloud.yaml). Its pre-deploy steps generate Serverpod code and build the Flutter web app. To deploy an authorized update from the server package:

```sh
cd waitway_server
serverpod cloud deploy
```

After rollout, open the web URL and confirm the dashboard loads. Refer to the [Serverpod Cloud deployment guide](https://docs.serverpod.dev/cloud/getting-started/launch) for the deployment workflow.

## Demo scope

WaitWay is a hackathon MVP. The assistant uses guided, dataset-based answers and does not call an external language model. The login and signup screens create a session-local demo profile; email OTP delivery and verification are not connected. Staff updates are a demonstration workflow. A real rollout would need participating venues and sufficient recent observations.

---

**WaitWay** · Know the wait. Plan your day.
