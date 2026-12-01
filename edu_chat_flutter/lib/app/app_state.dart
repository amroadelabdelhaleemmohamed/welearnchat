import 'package:edu_chat_client/edu_chat_client.dart';
import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';

import '../client.dart';

/// Global application state: the signed in profile and the rooms the user can
/// open. A single instance is shared by the whole widget tree so every screen
/// sees the same session.
class AppState extends ChangeNotifier {
  AppUser? user;
  List<RoomView> rooms = [];
  List<ClassOption> availableClasses = [];
  bool needsAdmin = true;
  bool initialized = false;
  bool busy = false;
  String? startupError;

  bool get isAuthenticated => client.auth.isAuthenticated;

  bool get isAdmin => user?.role == AppRole.admin;

  bool get isSupervisor => isAdmin || user?.role == AppRole.supervisor;

  /// Teachers, supervisors and admins may review messages.
  bool get isStaff => isSupervisor || user?.role == AppRole.teacher;

  RoomView? get announcementsRoom {
    for (final view in rooms) {
      if (view.room.type == RoomType.announcements) return view;
    }
    return null;
  }

  RoomView? get classRoom {
    for (final view in rooms) {
      if (view.room.type == RoomType.classRoom) return view;
    }
    return null;
  }

  /// All class rooms this account belongs to.
  List<RoomView> get classRooms => rooms
      .where((view) => view.room.type == RoomType.classRoom)
      .toList(growable: false);

  Future<void> bootstrap() async {
    initialized = false;
    startupError = null;
    notifyListeners();
    try {
      // The class list is public, so it is loaded even before sign-in.
      await loadCatalog();
      if (client.auth.isAuthenticated) {
        // Validates the stored token; it signs the user out when it expired.
        await client.auth.initialize(timeout: const Duration(seconds: 6));
      }
      if (client.auth.isAuthenticated) {
        await _loadProfileAndRooms();
      }
    } catch (error) {
      startupError = '$error';
    } finally {
      initialized = true;
      notifyListeners();
    }
  }

  Future<void> signIn(String email, String password) async {
    final auth = await client.emailIdp.login(
      email: email.trim().toLowerCase(),
      password: password,
    );
    await client.auth.updateSignedInUser(auth);
    await _loadProfileAndRooms();
    notifyListeners();
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
    UuidValue? classRoomId,
    String? instituteName,
    String? departmentName,
    String? regionName,
    String? phoneNumber,
  }) async {
    await client.account.register(
      email.trim().toLowerCase(),
      password,
      fullName.trim(),
      classRoomId,
      instituteName,
      departmentName,
      regionName,
      phoneNumber,
    );
    final auth = await client.emailIdp.login(
      email: email.trim().toLowerCase(),
      password: password,
    );
    await client.auth.updateSignedInUser(auth);
    await _loadProfileAndRooms();
    await loadCatalog();
    notifyListeners();
  }

  /// Saves the personal details from the account screen.
  Future<void> updateProfile({
    required String fullName,
    String? instituteName,
    String? departmentName,
    String? regionName,
    String? phoneNumber,
  }) async {
    user = await client.account.updateProfile(
      fullName.trim(),
      instituteName,
      departmentName,
      regionName,
      phoneNumber,
    );
    notifyListeners();
  }

  Future<void> signOut() async {
    await client.auth.signOutDevice();
    user = null;
    rooms = [];
    notifyListeners();
  }

  Future<void> refresh() async {
    await loadCatalog();
    if (!client.auth.isAuthenticated) return;
    await _loadProfileAndRooms();
    notifyListeners();
  }

  /// Refreshes the public class list used by sign-up and the join screen.
  Future<void> loadCatalog() async {
    final catalog = await client.catalog.load();
    availableClasses = catalog.classes;
    needsAdmin = catalog.needsAdmin;
    notifyListeners();
  }

  Future<void> joinClass(UuidValue roomId) async {
    await client.room.joinByClass(roomId);
    await _loadProfileAndRooms();
    notifyListeners();
  }

  /// Legacy code based join, kept for rooms created before the class list.
  Future<void> joinRoom(String code) async {
    await client.room.joinByCode(code.trim());
    await _loadProfileAndRooms();
    notifyListeners();
  }

  Future<void> _loadProfileAndRooms() async {
    user = await client.account.me();
    if (user == null) {
      rooms = [];
      return;
    }
    rooms = await client.room.myRooms();
  }
}

/// The shared state instance. `initializeClient()` runs before the widget tree
/// is built, so the client is ready here.
final AppState appState = AppState();
