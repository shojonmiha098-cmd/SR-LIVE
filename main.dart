import 'package:flutter/material.dart';

void main() => runApp(const SrLiveApp());

const ink = Color(0xFF111022);
const panel = Color(0xFF211D3B);
const violet = Color(0xFF9B75FF);
const cyan = Color(0xFF54D9E8);

class SrLiveApp extends StatelessWidget {
  const SrLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SR LIVE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ink,
        colorScheme: ColorScheme.fromSeed(
          seedColor: violet,
          brightness: Brightness.dark,
          surface: panel,
        ),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [HomePage(), RoomsPage(), CallsPage(), MessagesPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF19162D),
        indicatorColor: violet.withOpacity(.22),
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.groups_2_outlined), selectedIcon: Icon(Icons.groups_2), label: 'Rooms'),
          NavigationDestination(icon: Icon(Icons.videocam_outlined), selectedIcon: Icon(Icons.videocam), label: 'Calls'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat), label: 'Chat'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
      children: [
        Row(children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              gradient: const LinearGradient(colors: [violet, cyan]),
            ),
            child: const Icon(Icons.waves_rounded, color: ink, size: 30),
          ),
          const SizedBox(width: 12),
          const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('SR LIVE', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
            Text('Connect • Chat • Go Live', style: TextStyle(color: Colors.white60, fontSize: 11)),
          ]),
          const Spacer(),
          IconButton(onPressed: () => notice(context, 'Notifications will appear here.'), icon: const Icon(Icons.notifications_none_rounded)),
        ]),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF493078), Color(0xFF202A50), Color(0xFF174B58)]),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('YOUR WORLD, YOUR LIVE', style: TextStyle(fontSize: 11, letterSpacing: 1.4, color: Colors.white70, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Meet friends.\nShare the moment.', style: TextStyle(fontSize: 27, height: 1.12, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: ink),
              onPressed: () => notice(context, 'Live streaming setup will be connected in the next development phase.'),
              icon: const Icon(Icons.radio_button_checked),
              label: const Text('Start a Live'),
            )
          ]),
        ),
        const SizedBox(height: 24),
        sectionTitle('Live rooms', 'See all'),
        const SizedBox(height: 12),
        SizedBox(
          height: 164,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              LiveRoomCard(name: 'Music Lounge', people: '128 watching', color: Color(0xFF7B4ACB), icon: Icons.music_note),
              LiveRoomCard(name: 'বন্ধুদের আড্ডা', people: '56 watching', color: Color(0xFF1C8290), icon: Icons.forum),
              LiveRoomCard(name: 'Night Talk', people: '34 watching', color: Color(0xFFB15A7C), icon: Icons.nightlight_round),
            ],
          ),
        ),
        const SizedBox(height: 24),
        sectionTitle('Quick actions', ''),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: QuickTile(icon: Icons.video_call, title: 'Video call', onTap: () => notice(context, 'Video calling needs a connected calling service.'))),
          const SizedBox(width: 10),
          Expanded(child: QuickTile(icon: Icons.groups, title: 'Create room', onTap: () => notice(context, 'Room creation will be enabled after account and server setup.'))),
        ]),
      ],
    );
  }
}

Widget sectionTitle(String title, String action) => Row(children: [
  Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
  const Spacer(),
  if (action.isNotEmpty) Text(action, style: const TextStyle(color: cyan, fontSize: 12, fontWeight: FontWeight.w600)),
]);

class LiveRoomCard extends StatelessWidget {
  final String name, people;
  final Color color;
  final IconData icon;
  const LiveRoomCard({super.key, required this.name, required this.people, required this.color, required this.icon});
  @override
  Widget build(BuildContext context) => Container(
    width: 145, margin: const EdgeInsets.only(right: 11), padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(19), border: Border.all(color: Colors.white10)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: Center(child: Container(width: 62, height: 62, decoration: BoxDecoration(shape: BoxShape.circle, color: color.withOpacity(.22)), child: Icon(icon, size: 30, color: color)))),
      Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 3),
      Row(children: [const Icon(Icons.circle, size: 7, color: Colors.redAccent), const SizedBox(width: 5), Text(people, style: const TextStyle(fontSize: 10, color: Colors.white60))]),
    ]),
  );
}

class QuickTile extends StatelessWidget {
  final IconData icon; final String title; final VoidCallback onTap;
  const QuickTile({super.key, required this.icon, required this.title, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap, borderRadius: BorderRadius.circular(18),
    child: Container(padding: const EdgeInsets.all(17), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
      child: Row(children: [Icon(icon, color: cyan), const SizedBox(width: 9), Flexible(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)))])),
  );
}

class RoomsPage extends StatelessWidget {
  const RoomsPage({super.key});
  @override
  Widget build(BuildContext context) => PageScaffold(
    title: 'Group rooms', subtitle: 'Find a room and join the conversation',
    child: Column(children: [
      const InfoPanel(icon: Icons.groups_rounded, title: 'Your community starts here', text: 'Join public rooms or create a private room for your friends.'),
      const SizedBox(height: 16),
      const RoomRow(icon: Icons.music_note, title: 'Music Lounge', subtitle: 'Music • 128 members', tag: 'LIVE'),
      const RoomRow(icon: Icons.forum, title: 'বন্ধুদের আড্ডা', subtitle: 'Chat • 56 members', tag: 'LIVE'),
      const RoomRow(icon: Icons.sports_esports, title: 'Game Zone', subtitle: 'Gaming • 22 members', tag: 'JOIN'),
      const SizedBox(height: 12),
      FilledButton.icon(onPressed: () => notice(context, 'Room creation will be connected to the backend.'), icon: const Icon(Icons.add), label: const Text('Create a room')),
    ]),
  );
}

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});
  @override
  Widget build(BuildContext context) => PageScaffold(
    title: 'Video calls', subtitle: 'Talk face to face with your people',
    child: Column(children: const [
      InfoPanel(icon: Icons.video_call_rounded, title: 'Make a moment together', text: 'Start a one-to-one call or invite friends to a group video call.'),
      SizedBox(height: 18),
      RoomRow(icon: Icons.person, title: 'Private video call', subtitle: 'Call one friend', tag: 'SOON'),
      RoomRow(icon: Icons.groups, title: 'Group video call', subtitle: 'Invite multiple friends', tag: 'SOON'),
      Text('Real video and audio require LiveKit credentials and a secure server.', style: TextStyle(color: Colors.white54, fontSize: 12)),
    ]),
  );
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});
  @override
  Widget build(BuildContext context) => PageScaffold(
    title: 'Messages', subtitle: 'Your conversations in one place',
    child: Column(children: const [
      InfoPanel(icon: Icons.chat_bubble_rounded, title: 'Say hello', text: 'Private chats and group messages will appear here.'),
      SizedBox(height: 18),
      RoomRow(icon: Icons.mark_chat_unread, title: 'No messages yet', subtitle: 'When you connect with friends, chats will show here.', tag: ''),
    ]),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => PageScaffold(
    title: 'My profile', subtitle: 'Your SR LIVE identity',
    child: Column(children: const [
      SizedBox(height: 12),
      CircleAvatar(radius: 43, backgroundColor: Color(0xFF493078), child: Icon(Icons.person, size: 45)),
      SizedBox(height: 12),
      Text('Welcome to SR LIVE', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      Text('Set up your profile after sign-in is connected.', style: TextStyle(color: Colors.white60, fontSize: 12)),
      SizedBox(height: 24),
      RoomRow(icon: Icons.edit, title: 'Edit profile', subtitle: 'Name, photo and bio', tag: 'SOON'),
      RoomRow(icon: Icons.settings, title: 'Settings', subtitle: 'Privacy and notifications', tag: 'SOON'),
      RoomRow(icon: Icons.help_outline, title: 'Help & safety', subtitle: 'Report, block and get help', tag: 'SOON'),
    ]),
  );
}

class PageScaffold extends StatelessWidget {
  final String title, subtitle; final Widget child;
  const PageScaffold({super.key, required this.title, required this.subtitle, required this.child});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Text(title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
    const SizedBox(height: 4),
    Text(subtitle, style: const TextStyle(color: Colors.white60)),
    const SizedBox(height: 22),
    child,
  ]);
}

class InfoPanel extends StatelessWidget {
  final IconData icon; final String title, text;
  const InfoPanel({super.key, required this.icon, required this.title, required this.text});
  @override
  Widget build(BuildContext context) => Container(width: double.infinity, padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), gradient: const LinearGradient(colors: [Color(0xFF30234F), Color(0xFF173D49)])),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: cyan, size: 32), const SizedBox(height: 12),
      Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6), Text(text, style: const TextStyle(color: Colors.white70, height: 1.4)),
    ]),
  );
}

class RoomRow extends StatelessWidget {
  final IconData icon; final String title, subtitle, tag;
  const RoomRow({super.key, required this.icon, required this.title, required this.subtitle, required this.tag});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)),
    child: Row(children: [
      CircleAvatar(backgroundColor: violet.withOpacity(.18), child: Icon(icon, color: violet)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 11)),
      ])),
      if (tag.isNotEmpty) Text(tag, style: const TextStyle(color: cyan, fontSize: 10, fontWeight: FontWeight.bold)),
    ]),
  );
}

void notice(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}
