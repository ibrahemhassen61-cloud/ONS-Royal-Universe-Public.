
import 'package:flutter/material.dart';

void main() {
  runApp(const OnsApp());
}

const bg = Color(0xFF10091E);
const gold = Color(0xFFFFD68A);
const purple = Color(0xFF38205C);

class OnsApp extends StatelessWidget {
  const OnsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ONS Royal Universe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class RoomData {
  final String name;
  final int members;
  final String emoji;
  final Color color;

  const RoomData(
    this.name,
    this.members,
    this.emoji,
    this.color,
  );
}

const rooms = <RoomData>[
  RoomData('قصر الملوك', 8427, '🏰', Color(0xFF8D5BC4)),
  RoomData('ليالي العرب', 5631, '🌙', Color(0xFF365BA4)),
  RoomData('مملكة العشاق', 5219, '💜', Color(0xFFA34789)),
  RoomData('نجوم الليل', 3908, '✨', Color(0xFF346B91)),
  RoomData('صداقة أُنس', 3542, '🌹', Color(0xFF8E456D)),
  RoomData('قصر أُنس', 3117, '👑', Color(0xFF7860A6)),
  RoomData('العائلة الملكية', 2846, '🦁', Color(0xFF9B6B39)),
  RoomData('عشاق الفن', 2639, '🎸', Color(0xFF6654A2)),
  RoomData('همسات', 2417, '🦋', Color(0xFF954B7E)),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        centerTitle: true,
        title: const Text(
          '♛  ONS  ♛',
          style: TextStyle(
            color: gold,
            fontSize: 27,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: IndexedStack(
        index: selected,
        children: [
          _homeContent(),
          const SimplePage('المنتدى', '💬'),
          const MarketPage(),
          const SimplePage('الرسائل', '✉️'),
          const SimplePage('الملف الشخصي', '👑'),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF201331),
        indicatorColor: const Color(0xFF594078),
        selectedIndex: selected,
        onDestinationSelected: (value) {
          setState(() => selected = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            label: 'المنتدى',
          ),
          NavigationDestination(
            icon: Icon(Icons.diamond_outlined),
            label: 'المتجر',
          ),
          NavigationDestination(
            icon: Icon(Icons.mail_outline),
            label: 'الرسائل',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'حسابي',
          ),
        ],
      ),
    );
  }

  Widget _homeContent() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [Color(0xFF654292), Color(0xFF231234)],
            ),
            border: Border.all(color: gold),
          ),
          child: const Column(
            children: [
              Text('👑', style: TextStyle(fontSize: 48)),
              SizedBox(height: 8),
              Text(
                'أهلاً بك في عالم أُنس الملكي',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: gold,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text('غرف صوتية • أصدقاء • هدايا • فعاليات'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          '🔥 الترند اليومي',
          textAlign: TextAlign.right,
          style: TextStyle(
            color: gold,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _roomCard(rooms[0], 210),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _roomCard(rooms[1], 165)),
            const SizedBox(width: 10),
            Expanded(child: _roomCard(rooms[2], 165)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _roomCard(rooms[3], 135)),
            const SizedBox(width: 8),
            Expanded(child: _roomCard(rooms[4], 135)),
            const SizedBox(width: 8),
            Expanded(child: _roomCard(rooms[5], 135)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _roomCard(rooms[6], 135)),
            const SizedBox(width: 8),
            Expanded(child: _roomCard(rooms[7], 135)),
            const SizedBox(width: 8),
            Expanded(child: _roomCard(rooms[8], 135)),
          ],
        ),
      ],
    );
  }

  Widget _roomCard(RoomData room, double height) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => VoiceRoom(room: room),
          ),
        );
      },
      child: Container(
        height: height,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: gold.withOpacity(0.65)),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [room.color, bg],
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                room.emoji,
                style: TextStyle(fontSize: height > 200 ? 90 : 48),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(7),
                color: bg.withOpacity(0.88),
                child: Column(
                  children: [
                    Text(
                      room.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: gold,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '👥 ${room.members}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VoiceRoom extends StatelessWidget {
  final RoomData room;

  const VoiceRoom({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: Text(room.name),
      ),
      body: Column(
        children: [
          const SizedBox(height: 18),
          const Text(
            '♛ ONS ROYAL ROOM ♛',
            style: TextStyle(
              color: gold,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 20,
                childAspectRatio: 0.8,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [gold, purple],
                        ),
                        border: Border.all(color: gold, width: 2),
                      ),
                      child: const Icon(
                        Icons.mic_none,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'مايك ${index + 1}',
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: Color(0xFF241535),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(22),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.mic, color: gold),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.chat_bubble_outline),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MarketPage(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.card_giftcard,
                    color: gold,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MarketPage extends StatelessWidget {
  const MarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    const gifts = [
      ('🌹', 'وردة', '10'),
      ('💎', 'ألماسة', '100'),
      ('👑', 'تاج ملكي', '1,000'),
      ('🚗', 'سيارة ملكية', '10,000'),
      ('🐉', 'التنين', '100,000'),
      ('🏰', 'القصر الأسطوري', '5,000,000'),
    ];

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text('💎 متجر أُنس'),
        backgroundColor: bg,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: gifts.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (context, index) {
          final gift = gifts[index];
          return Container(
            decoration: BoxDecoration(
              color: purple,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: gold),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(gift.$1, style: const TextStyle(fontSize: 55)),
                const SizedBox(height: 10),
                Text(gift.$2),
                const SizedBox(height: 6),
                Text(
                  '💎 ${gift.$3}',
                  style: const TextStyle(
                    color: gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class SimplePage extends StatelessWidget {
  final String title;
  final String emoji;

  const SimplePage(this.title, this.emoji, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 70)),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(
              color: gold,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 10),
          const Text('قريباً في عالم أُنس'),
        ],
      ),
    );
  }
}
