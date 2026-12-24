# eApp

Flutter app for the eWeb API (login by e-mail, Clients CRUD). Everything runs in Docker;
nothing needs to be installed on the host.

    # any flutter/dart command
    docker compose run --rm flutter flutter pub get
    docker compose run --rm flutter flutter analyze

    # web dev server (needs eWeb running on :8080)
    docker compose up web            # http://localhost:8090

    # release builds
    docker compose run --rm flutter flutter build web --release \
        --dart-define=API_BASE_URL=http://localhost:8080
    docker compose run --rm flutter flutter build apk --release \
        --dart-define=API_BASE_URL=http://<your-ip>:8080

The Flutter project lives in this folder. `API_BASE_URL` comes from `--dart-define` (default `http://localhost:8080`).

## Structure (lib)

- `core/`: config, theme (the palette is brand-neutral: edit `AppColors` when the logo is
  defined), Dio client + token storage, locale controller.
- `features/auth`: login and the signed-in user (roles/permissions from `/auth/me`).
- `features/clients`: list (search, filters, infinite scroll), detail, create/edit form.
- `features/home`, `features/profile`, `features/shell.dart` (bottom navigation).
- `l10n/`: ARB files for en, es and pt; run `flutter gen-l10n` after editing them.

Buttons and tabs follow the user's laravel-admin permissions (`clients.view|create|update|delete`).

## Notes

- The container runs as root (the SDK in the image is root-owned); the compose entrypoint
  chowns `app/` back to your user after each command.
- An Android emulator or device is not part of this Docker setup: build the APK in Docker
  and install it on the phone.
