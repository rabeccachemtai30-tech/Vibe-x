import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VIBE-X',
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFF0F0B1E)),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B1E),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('VIBE-X', style: TextStyle(color: Color(0xFF14E5C5), fontSize: 48, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Connect. Share. Vibe.', style: TextStyle(color: Colors.white70, fontSize: 16)),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7C3AED), padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16)),
              child: const Text('Get Started', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B1E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Text('Welcome to VIBE-X', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Connect with the world', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(color: const Color(0xFF1E1538), borderRadius: BorderRadius.circular(12)),
                child: const Row(
                  children: [
                    Text('🇰🇪', style: TextStyle(fontSize: 20)),
                    SizedBox(width: 8),
                    Text('Kenya +254', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: 'Phone Number',
                  hintStyle: const TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: const Color(0xFF1E1538),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 16),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Swahili', style: TextStyle(color: Color(0xFF14E5C5), fontWeight: FontWeight.bold)),
                  SizedBox(width: 16),
                  Text('English', style: TextStyle(color: Colors.white54)),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => HomeFeedScreen()));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7C3AED), padding: const EdgeInsets.symmetric(vertical: 16)),
                  child: const Text('Continue / Endelea', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeFeedScreen extends StatelessWidget {
  const HomeFeedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0B1E),
        title: const Text('VIBE-X', style: TextStyle(color: Color(0xFF14E5C5), fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.white),
          SizedBox(width: 16),
          Icon(Icons.chat_bubble_outline, color: Colors.white),
          SizedBox(width: 16),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Home Feed • From around the world 🌍', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _post('Amara', '🇰🇪 Kenya', 'Karibu Nairobi! Hii ni moto 🔥', '❤️ 2.4k  💬 189'),
          _post('Diego', '🇧🇷 Brazil', 'Hello from São Paulo! Football vibes ⚽', '❤️ 1.8k  💬 120'),
          _post('Yuki', '🇯🇵 Japan', 'Good morning from Tokyo! 🌸', '❤️ 3.1k  💬 245'),
          _post('Fatima', '🇳🇬 Nigeria', 'Lagos to the world! Afrobeats forever 🎵', '❤️ 4.2k  💬 312'),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E1538),
        selectedItemColor: const Color(0xFF14E5C5),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => VideosScreen()));
          } else if (index == 4) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline), label: 'Videos'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Post'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  static Widget _post(String name, String country, String text, String stats) {
    return Card(
      color: const Color(0xFF1E1538),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(backgroundColor: Color(0xFF7C3AED), child: Icon(Icons.person, color: Colors.white)),
                const SizedBox(width: 12),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text(country, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                ]),
              ],
            ),
            const SizedBox(height: 12),
            Text(text, style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 12),
            Text(stats, style: const TextStyle(color: Colors.white54)),
          ],
        ),
      ),
    );
  }
}

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0B1E),
        title: const Text('Videos', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 16),
        ],
      ),
      body: PageView(
        scrollDirection: Axis.vertical,
        children: [
          _video('Amara', '🇰🇪 Kenya', 'Nairobi vibes! 🔥 #VibeX', '2.4M'),
          _video('Diego', '🇧🇷 Brazil', 'Samba in São Paulo! ⚽ #VibeX', '1.8M'),
          _video('Yuki', '🇯🇵 Japan', 'Tokyo night walk 🌸 #VibeX', '3.1M'),
          _video('Fatima', '🇳🇬 Nigeria', 'Afrobeats dance 💃 #VibeX', '4.2M'),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E1538),
        selectedItemColor: const Color(0xFF14E5C5),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => HomeFeedScreen()));
          } else if (index == 4) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline), label: 'Videos'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Post'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  static Widget _video(String name, String country, String caption, String views) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1538),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          const Center(child: Icon(Icons.play_circle_fill, size: 80, color: Color(0xFF14E5C5))),
          Positioned(
            left: 16,
            bottom: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('@$name • $country', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(caption, style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 4),
                Text('👁 $views views', style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          const Positioned(
            right: 16,
            bottom: 80,
            child: Column(
              children: [
                Icon(Icons.favorite, color: Colors.red, size: 32),
                SizedBox(height: 4),
                Text('245k', style: TextStyle(color: Colors.white, fontSize: 12)),
                SizedBox(height: 16),
                Icon(Icons.chat_bubble, color: Colors.white, size: 32),
                SizedBox(height: 4),
                Text('1.2k', style: TextStyle(color: Colors.white, fontSize: 12)),
                SizedBox(height: 16),
                Icon(Icons.share, color: Colors.white, size: 32),
                SizedBox(height: 4),
                Text('Share', style: TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0B1E),
        title: const Text('@you', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.menu, color: Colors.white),
          SizedBox(width: 16),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFF7C3AED),
              child: Icon(Icons.person, size: 48, color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          const Center(child: Text('Your Name', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold))),
          const Center(child: Text('@yourusername • 🇰🇪 Kenya', style: TextStyle(color: Colors.white54))),
          const SizedBox(height: 8),
          const Center(child: Text('Karibu VIBE-X! 🌍 | Nairobi', style: TextStyle(color: Colors.white70))),
          const SizedBox(height: 16),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(children: [Text('24', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)), Text('Posts', style: TextStyle(color: Colors.white54))]),
              Column(children: [Text('1.2k', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)), Text('Followers', style: TextStyle(color: Colors.white54))]),
              Column(children: [Text('345', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)), Text('Following', style: TextStyle(color: Colors.white54))]),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7C3AED)), child: const Text('Edit Profile', style: TextStyle(color: Colors.white)))),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E1538)), child: const Text('Share', style: TextStyle(color: Colors.white)))),
            ],
          ),
          const SizedBox(height: 24),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text('Posts', style: TextStyle(color: Color(0xFF14E5C5), fontWeight: FontWeight.bold)),
              Text('Videos', style: TextStyle(color: Colors.white54)),
              Text('Liked', style: TextStyle(color: Colors.white54)),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            children: List.generate(6, (i) => Container(
              decoration: BoxDecoration(color: const Color(0xFF1E1538), borderRadius: BorderRadius.circular(12)),
              child: const Center(child: Icon(Icons.image, color: Colors.white54)),
            )),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E1538),
        selectedItemColor: const Color(0xFF14E5C5),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        currentIndex: 4,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => HomeFeedScreen()));
          } else if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => VideosScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline), label: 'Videos'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Post'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
