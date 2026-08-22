import 'package:flutter/material.dart';

void main() => runApp(const NonysDateApp());

class NonysDateApp extends StatelessWidget {
  const NonysDateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CHATmeNOW',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE91E63)),
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFE5EF), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
                const Spacer(flex: 2),
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFE91E63),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 24,
                        spreadRadius: 2,
                        color: Colors.pink.withOpacity(.18),
                      )
                    ],
                  ),
                  child: const Icon(Icons.favorite_rounded, color: Colors.white, size: 58),
                ),
                const SizedBox(height: 28),
                const Text(
                  'CHATmeNOW',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800, letterSpacing: 1.2),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Meet. Match. Connect.',
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Find meaningful connections with people who share your interests and intentions.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, height: 1.5, color: Colors.black54),
                ),
                const Spacer(flex: 3),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CreateProfileScreen()),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFE91E63),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    ),
                    child: const Text('Create Account', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    ),
                    child: const Text('I Already Have an Account', style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 18),
                const Text('By continuing, you agree to our Terms & Privacy Policy.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black45)),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CreateProfileScreen extends StatefulWidget {
  const CreateProfileScreen({super.key});
  @override
  State<CreateProfileScreen> createState() => _CreateProfileScreenState();
}

class _CreateProfileScreenState extends State<CreateProfileScreen> {
  final name = TextEditingController();
  final age = TextEditingController();
  final location = TextEditingController();
  final bio = TextEditingController();
  String gender = 'Select gender';

  @override
  void dispose() {
    name.dispose(); age.dispose(); location.dispose(); bio.dispose(); super.dispose();
  }

  InputDecoration field(String label, IconData icon) => InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Your Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Tell us about you', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('You can update these details later.'),
          const SizedBox(height: 24),
          TextField(controller: name, decoration: field('Name', Icons.person_outline)),
          const SizedBox(height: 14),
          TextField(controller: age, keyboardType: TextInputType.number, decoration: field('Age', Icons.cake_outlined)),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            value: gender,
            decoration: field('Gender', Icons.wc_outlined),
            items: const ['Select gender', 'Woman', 'Man', 'Non-binary'].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
            onChanged: (v) => setState(() => gender = v!),
          ),
          const SizedBox(height: 14),
          TextField(controller: location, decoration: field('Location', Icons.location_on_outlined)),
          const SizedBox(height: 14),
          TextField(controller: bio, maxLines: 4, decoration: field('Short bio', Icons.edit_note_outlined)),
          const SizedBox(height: 22),
          SizedBox(
            height: 54,
            child: FilledButton(
              onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const DiscoverScreen())),
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFFE91E63), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: const Text('Continue', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});
  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  int index = 0;
  final profiles = const [
    ('Amara', 27, 'Lagos', 'Music • Travel • Food'),
    ('Chidinma', 25, 'Enugu', 'Books • Fashion • Movies'),
    ('Ada', 29, 'Abuja', 'Fitness • Business • Art'),
  ];

  @override
  Widget build(BuildContext context) {
    final p = profiles[index % profiles.length];
    return Scaffold(
      appBar: AppBar(title: const Text('CHATmeNOW'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Expanded(
              child: Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                child: Container(
                  decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFFC1D6), Color(0xFFF7F7F7)])),
                  child: Stack(
                    children: [
                      const Center(child: Icon(Icons.person, size: 150, color: Colors.white70)),
                      Positioned(left: 22, right: 22, bottom: 24, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('${p.$1}, ${p.$2}', style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                        Text(p.$3, style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 8),
                        Text(p.$4, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      ])),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _action(Icons.close, Colors.black54, () => setState(() => index++)),
              _action(Icons.favorite, const Color(0xFFE91E63), () => setState(() => index++)),
            ]),
            const SizedBox(height: 8),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(selectedIndex: 0, destinations: const [
        NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Discover'),
        NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Matches'),
        NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Chat'),
        NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
      ]),
    );
  }

  Widget _action(IconData icon, Color color, VoidCallback onTap) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(40),
    child: Container(width: 68, height: 68, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color.withOpacity(.25), width: 2)), child: Icon(icon, size: 32, color: color)),
  );
}
