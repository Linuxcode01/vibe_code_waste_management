# Waste Management App Architecture

## 1) Selected Stack
- Mobile App: Flutter (Material 3)
- State Management: Riverpod
- Architecture: Clean architecture style (domain/data/presentation)
- Backend Option (recommended for scale): Spring Boot REST + PostgreSQL + WebSocket
- Auth: JWT-based role auth (`USER`, `DRIVER`)
- Maps/Location: Google Maps API + device GPS
- Image Storage: Cloud Storage / S3-compatible object storage
- Push Notifications: FCM or OneSignal

## 2) Flutter Folder Structure (Implemented)
```text
lib/
  main.dart
  src/
    app/
      waste_management_app.dart
      theme/
        app_theme.dart
    core/
      utils/
        date_utils.dart
        haversine.dart
    domain/
      entities/
        app_session.dart
        driver_profile.dart
        geo_point.dart
        user_profile.dart
        waste_request.dart
      repositories/
        auth_repository.dart
        driver_tracking_repository.dart
        media_repository.dart
        waste_request_repository.dart
    data/
      seed/
        seed_data.dart
      services/
        api_service.dart
      repositories/
        in_memory_auth_repository.dart
        in_memory_driver_tracking_repository.dart
        in_memory_media_repository.dart
        in_memory_waste_request_repository.dart
    presentation/
      controllers/
        app_session_controller.dart
        request_controller.dart
      providers/
        app_providers.dart
      screens/
        role_selection_screen.dart
        user/
          user_shell_screen.dart
          user_home_screen.dart
          user_request_compose_screen.dart
          user_request_detail_screen.dart
          user_history_screen.dart
          user_profile_screen.dart
        driver/
          driver_shell_screen.dart
          driver_home_screen.dart
          driver_accepted_requests_screen.dart
          driver_job_detail_screen.dart
          driver_history_screen.dart
          driver_profile_screen.dart
      widgets/
        empty_state_view.dart
        map_preview_card.dart
        request_card.dart
        status_badge.dart
        status_timeline.dart
```

## 3) API Endpoints (Spring Boot Contract)

### Auth
- `POST /api/v1/auth/login`
- `POST /api/v1/auth/refresh`
- `POST /api/v1/auth/logout`

### User Requests
- `POST /api/v1/requests`
- `GET /api/v1/requests/today?userId={id}`
- `GET /api/v1/requests/history?userId={id}&status={status}`
- `GET /api/v1/requests/{requestId}`
- `PATCH /api/v1/requests/{requestId}/location`

### Driver Jobs
- `GET /api/v1/driver/requests/incoming?driverId={id}`
- `POST /api/v1/driver/requests/{requestId}/accept`
- `POST /api/v1/driver/requests/{requestId}/reject`
- `PATCH /api/v1/driver/requests/{requestId}/status` (accepted/in_progress/completed)
- `GET /api/v1/driver/requests/active?driverId={id}`
- `GET /api/v1/driver/requests/history?driverId={id}&range={today|week|month|all}`

### Media Upload
- `POST /api/v1/media/upload-url` (returns presigned upload URL)
- `POST /api/v1/media/confirm`

### Tracking / Realtime
- `POST /api/v1/driver/location` (driver publishes location)
- `GET /api/v1/driver/location/{driverId}`
- WebSocket topics:
  - Driver location stream: `/topic/driver/{driverId}/location`
  - User request updates: `/topic/user/{userId}/requests`
  - Driver incoming updates: `/topic/driver/{driverId}/incoming`

## 4) PostgreSQL Schema (Core Tables)

### users
- `id UUID PK`
- `name TEXT`
- `phone TEXT UNIQUE`
- `address TEXT`
- `role VARCHAR(20)` (`USER`, `DRIVER`)
- `language VARCHAR(10)`
- `is_active BOOLEAN`
- `created_at TIMESTAMP`

### driver_profiles
- `user_id UUID PK/FK -> users.id`
- `vehicle_number TEXT`
- `vehicle_type TEXT`
- `is_online BOOLEAN`
- `last_lat DOUBLE PRECISION`
- `last_lng DOUBLE PRECISION`
- `updated_at TIMESTAMP`

### waste_requests
- `id UUID PK`
- `user_id UUID FK -> users.id`
- `driver_id UUID FK -> users.id NULL`
- `before_image_url TEXT`
- `after_image_url TEXT NULL`
- `pickup_address TEXT`
- `pickup_lat DOUBLE PRECISION`
- `pickup_lng DOUBLE PRECISION`
- `status VARCHAR(20)` (`PENDING`, `ACCEPTED`, `IN_PROGRESS`, `COMPLETED`)
- `requested_at TIMESTAMP`
- `accepted_at TIMESTAMP NULL`
- `completed_at TIMESTAMP NULL`

### request_status_log
- `id UUID PK`
- `request_id UUID FK -> waste_requests.id`
- `from_status VARCHAR(20)`
- `to_status VARCHAR(20)`
- `changed_by UUID FK -> users.id`
- `changed_at TIMESTAMP`

### driver_location_events
- `id BIGSERIAL PK`
- `driver_id UUID FK -> users.id`
- `lat DOUBLE PRECISION`
- `lng DOUBLE PRECISION`
- `captured_at TIMESTAMP`

## 5) Realtime Driver Location Update Logic
1. Driver app sends location every 3-5 seconds (or when moved > 20m).
2. Backend validates JWT + driver online state.
3. Backend stores latest location and pushes over WebSocket topic.
4. User request detail subscribes to assigned driver topic.
5. UI map refreshes marker + ETA/distance each update.

## 6) Image Upload Logic
1. Client requests presigned upload URL from backend.
2. Client uploads image directly to object storage.
3. Client calls confirm API with file key/path.
4. Backend stores final CDN URL in `waste_requests.before_image_url` or `after_image_url`.
5. Request update event emitted to user/driver subscribers.

## 7) Status Lifecycle Enforcement
- Valid transitions:
  - `PENDING -> ACCEPTED`
  - `ACCEPTED -> IN_PROGRESS`
  - `IN_PROGRESS -> COMPLETED`
- Invalid transitions rejected with HTTP `409 Conflict`.
- Every status change written to `request_status_log`.

## 8) Current App Integration Notes
- Repository interfaces in `lib/src/domain/repositories` already abstract backend.
- Replace in-memory repositories with API-backed implementations without changing UI layer.
- UI already supports:
  - USER today/history/detail/profile
  - DRIVER map/incoming/accepted/detail/history/profile
  - Dark/light toggle and role switching
  - Haversine-based distance display
