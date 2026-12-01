import 'package:flutter/material.dart';

import '../app/app_state.dart';
import 'admin_screen.dart';
import 'chat_screen.dart';
import 'join_room_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final classRoom = appState.classRoom;
        final announcements = appState.announcementsRoom;

        final pages = <Widget>[
          if (classRoom != null)
            ChatScreen(
              key: ValueKey('class-${classRoom.room.id}'),
              view: classRoom,
            )
          else
            const JoinRoomScreen(),
          if (announcements != null)
            ChatScreen(
              key: ValueKey('announcements-${announcements.room.id}'),
              view: announcements,
            )
          else
            const _LoadingRoom(),
          if (appState.isSupervisor) const AdminScreen(),
        ];

        if (_index >= pages.length) _index = 0;

        return Scaffold(
          body: IndexedStack(index: _index, children: pages),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (index) => setState(() => _index = index),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.forum_outlined),
                selectedIcon: const Icon(Icons.forum_rounded),
                label: classRoom == null ? 'انضمام' : 'غرفة الصف',
              ),
              const NavigationDestination(
                icon: Icon(Icons.campaign_outlined),
                selectedIcon: Icon(Icons.campaign_rounded),
                label: 'الإعلانات',
              ),
              if (appState.isSupervisor)
                const NavigationDestination(
                  icon: Icon(Icons.admin_panel_settings_outlined),
                  selectedIcon: Icon(Icons.admin_panel_settings_rounded),
                  label: 'الإدارة',
                ),
            ],
          ),
        );
      },
    );
  }
}

class _LoadingRoom extends StatelessWidget {
  const _LoadingRoom();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
