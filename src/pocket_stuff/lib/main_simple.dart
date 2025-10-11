import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';

void main() {
  runApp(const PocketStuffApp());
}

class PocketStuffApp extends StatelessWidget {
  const PocketStuffApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pocket Stuff',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tools = [
      {'name': 'Rezsó', 'icon': Icons.local_fire_department, 'screen': const StoveScreen()},
      {'name': 'Lámpa', 'icon': Icons.lightbulb, 'screen': null},
      {'name': 'Hangerő', 'icon': Icons.volume_up, 'screen': null},
      {'name': 'Kamera', 'icon': Icons.camera_alt, 'screen': null},
      {'name': 'Jegyzet', 'icon': Icons.note, 'screen': null},
      {'name': 'Óra', 'icon': Icons.alarm, 'screen': null},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pocket Stuff'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: tools.length,
          itemBuilder: (context, index) {
            final tool = tools[index];
            return GestureDetector(
              onTap: () {
                if (tool['screen'] != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => tool['screen']),
                  );
                } else {
                  _showComingSoonDialog(context, tool['name']);
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      tool['icon'],
                      size: 48,
                      color: Colors.deepPurple,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      tool['name'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context, String toolName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hamarosan'),
          content: Text('$toolName funkció hamarosan elérhető lesz!'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}

class StoveScreen extends StatefulWidget {
  const StoveScreen({super.key});

  @override
  State<StoveScreen> createState() => _StoveScreenState();
}

class _StoveScreenState extends State<StoveScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: () async {
          print("🔥🔥🔥 ÉRINTÉS ÉSZLELVE! 🔥🔥🔥");
          
          try {
            await Vibration.vibrate(duration: 500);
            print("🔥 VIBRÁCIÓ MEGTÖRTÉNT!");
          } catch (e) {
            print("🔥 Vibráció hiba: $e");
          }
        },
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.black,
          child: SafeArea(
            child: Stack(
              children: [
                // Vissza gomb
                Positioned(
                  top: 20,
                  left: 20,
                  child: IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
                
                // Középen vibráció teszt gomb
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                        ),
                        onPressed: () async {
                          print("🔥🔥🔥 GOMB MEGNYOMVA! 🔥🔥🔥");
                          try {
                            await Vibration.vibrate(duration: 500);
                            print("🔥 GOMB VIBRÁCIÓ MEGTÖRTÉNT!");
                          } catch (e) {
                            print("🔥 Gomb vibráció hiba: $e");
                          }
                        },
                        child: Text("VIBRÁCIÓ TESZT", style: TextStyle(fontSize: 18)),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Érintse meg a képernyőt vagy a gombot",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}