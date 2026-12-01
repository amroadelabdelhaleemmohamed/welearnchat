# Flutter & Serverpod project

This project is a Flutter app (frontend) backed by a Serverpod server (backend). Always build the app's backend with Serverpod.
Build for multiple users, use Serverpod's built-in authentication, which is already set up in `lib/server.dart`.

The server and Flutter app run under the Serverpod runner, a background process per server package. The user attaches to it with `serverpod start`. There is no need to check if the server is running: make the changes and call the `serverpod` MCP tools as needed. If the server is not running, an informative error message will be received from the MCP server. Then call `tail_runner_logs` to learn whether it is still starting or why it stopped. If nothing is running, start it with `serverpod runner start` in `edu_chat_server`, which returns once the server is up and leaves it running for the user to attach to. If it fails, fix the cause it reports (a build error, a port held by another process, Docker) instead of retrying; only a `serverpod runner start` your shell killed on a timeout is run again, since the runner keeps starting. Flutter apps declared with `auto_launch` launch once the user attaches; launch any app before that with the MCP tool `spawn_flutter_app`. Leave the runner running, and run `serverpod runner stop` only when asked.

While running, the runner watches for file changes to run incremental code generation and hot reload both the server and the Flutter app. `serverpod runner status` prints its state and the server addresses, which are not always the configured ports when another Serverpod runner on the machine holds them.

Calling `serverpod generate` directly is not needed, but might be useful to troubleshoot when an incremental generation fails.

ALWAYS use the MCP server instead of the command line for the tasks below. The `serverpod runner` commands are the exception: they manage the stack itself. Use the MCP server to:

- `create_migration` and `apply_migrations` for database (after you change data models).
- `create_repair_migration` if the database has drifted out of sync with the migrations.
- `tail_server_logs` to read logs from the server.
- `tail_runner_logs` to read the output of the runner itself (code generation, compilation, Docker, raw server output). The only tool that also works while the server is starting or after it stopped.
- `tail_flutter_logs` to read the raw stdout/stderr of the Flutter app.
- `hot_reload` / `hot_restart` to reload or restart the server and the Flutter app. ALWAYS call `hot_restart` after doing changes in the Flutter app that may not work with normal hot reload (which is automatically applied).
- `spawn_flutter_app` to start a Flutter app declared under `serverpod: flutter_apps:` in the server `pubspec.yaml`.
- `get_flutter_app_dtd` (Dart tooling daemon) for connecting to the app through the `dart` MCP.

NEVER edit generated code. The server's `lib/src/generated/` directory and the whole `edu_chat_client` package are rewritten by the code generator. Change the `.spy.yaml` models, the endpoints, or `lib/server.dart` instead.

Migrations are a narrow exception: the `migration.sql` of a generated migration MAY be edited by hand when the generated SQL would lose data — to add a data transformation, or to reach a destructive change through non-destructive steps. Never touch the other files in the migration directory, and keep the schema the SQL ends up with identical to `definition.sql` — new databases are created from that file and never run `migration.sql`.

Only when the MCP is not available or `serverpod runner start` cannot bring the server up, fall back to the CLI in the server package:

- `serverpod generate` to regenerate the client and the generated server code.
- `serverpod create-migration` after changing a model with a `table` (add `--force` for destructive changes). It only writes the migration; the runner applies pending migrations when it boots the server.

Tests need no Docker. `config/test.yaml` sets `database.dataPath`, so Serverpod starts and manages the test database (an embedded PostgreSQL) itself, and the project's `docker-compose.yaml` is not used for it. Just run `dart test` in the server package.

Checklist after doing changes, in this order:

- `dart analyze` (CLI)
- `dart format` (CLI)
- `create_migration` and `apply_migrations` (MCP - only if necessary)
- Do `serverpod` MCP `hot_restart` if required (hot reload is done automatically). Will also hot restart Flutter app
- Run tests, if applicable (`dart test` in the server package)
- Check `serverpod` MCP `tail_server_logs` and `tail_flutter_logs` for any issues.

If the user asks you to test the app:

1. Use `get_flutter_app_dtd` (`serverpod` MCP) to get the Flutter app's DTD
2. Pass the DTD to `connect_dart_tooling_daemon` (`dart` MCP) to connect to the app
3. Use `flutter_driver` (`dart` MCP) to navigate through the app

The app is launched from `edu_chat_flutter/lib/driver.dart`, which starts the Flutter driver extension with text entry emulation turned off so the app stays usable by hand. To let the driver type, set `enableTextEntryEmulation: true` there and `hot_restart` the app.

## The app: EduChat

Arabic RTL classroom chat. One closed room per class plus a single school announcements room; no private chats anywhere in the schema. Roles are `admin`, `supervisor`, `teacher`, `student` and every permission is checked server-side.

- **Admin account:** the first account registered on an empty deployment becomes `admin` (see `AccountEndpoint.register`). In the current dev database it is `admin@test.local` / `password123`, created by `edu_chat_flutter/tool/smoke_test.dart`. An admin creates classes and promotes users from the `الإدارة` tab; `AccountEndpoint.claimAdmin` can still promote the first account if no admin exists.
- **Joining a class:** students pick their class from a dropdown. `CatalogEndpoint.load()` is public and returns only `id`, `name`, `gradeLevel`, `academicYear` plus `needsAdmin` — never a join code. Registration takes a `UuidValue? classRoomId`; a non-admin must choose an existing class room. `RoomEndpoint.joinByClass()` is used by the later `انضمام` screen. The old `joinByCode` endpoints still exist for already-created rooms but are not exposed in the UI.
- **Server layout:** `edu_chat_server/lib/src/endpoints/` (account, catalog, room, message, moderation, admin, stream), `services/` (auth context, authorization, rate limiter, room, audit, settings), and `models/*.spy.yaml` for the protocol. Generated code under `lib/src/generated/` and the whole `edu_chat_client` package must never be edited by hand.
- **Client layout:** `edu_chat_flutter/lib/client.dart` sets up the Serverpod client, `app/app_state.dart` is a single shared `ChangeNotifier` (the app does not currently use Riverpod), `screens/` holds auth, home, chat, join, room management and admin screens. `main.dart` forces RTL and Arabic localization.
- **Staff login:** `screens/auth_screen.dart` has a `دخول المدير والمشرف` button that navigates to the separate `screens/staff_login_screen.dart`. That screen accepts only accounts with `appState.isSupervisor` (admin or supervisor) and opens `screens/admin_screen.dart`; teachers/students are signed out and rejected. From the admin panel an admin can create classes, assign teachers by email, and promote a registered account to supervisor with `تعيين مشرف من الحسابات المسجّلة` (`AdminEndpoint.setUserRole`). The admin screen has a logout button.
- **Streaming:** room events go to `room_{roomId}`, pending moderation events to `moderation_{roomId}`, and member status changes to `user_{userId}` via `session.messages`.
- **Web build:** run `flutter build web --base-href /` in `edu_chat_flutter`, then mirror `build/web` into `edu_chat_server/web/app`. The server serves that directory at `http://localhost:8082` (restart the runner after the first deploy so `FlutterRoute` is registered). `web/app/assets/assets/config.json` is generated dynamically by `AppConfigRoute`.
- **Tests:** `dart test` in `edu_chat_server`, and the end-to-end `dart run tool/smoke_test.dart` in `edu_chat_flutter` (needs the runner up; it creates test rooms/accounts in the dev database). The smoke test covers the public catalog, dropdown-based registration, streams, moderation, freeze, announcements restrictions, clear confirmation, audit and the global switch.
- Browser-based UI checks need a **visible** desktop window: Chromium pauses `requestAnimationFrame` when the window is occluded, so Flutter web renders no frame in that state.
