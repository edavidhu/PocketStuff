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
    // Eszközök listája
    final List<Map<String, dynamic>> tools = [
      {
        'name': 'Rezsó',
        'icon': Icons.kitchen,
        'screen': const StoveScreen(),
      },
      {
        'name': 'Számológép',
        'icon': Icons.calculate,
        'screen': null,
      },
      {
        'name': 'Stopperóra',
        'icon': Icons.timer,
        'screen': null,
      },
      {
        'name': 'Jegyzetfüzet',
        'icon': Icons.note,
        'screen': null,
      },
      {
        'name': 'Zseblámpa',
        'icon': Icons.flashlight_on,
        'screen': null,
      },
      {
        'name': 'Hangfelvevő',
        'icon': Icons.mic,
        'screen': null,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Pocket Stuff'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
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
      builder: (context) {
        return AlertDialog(
          title: Text(toolName),
          content: const Text('Ez a funkció hamarosan elérhető lesz!'),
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

class _StoveScreenState extends State<StoveScreen> with TickerProviderStateMixin {
  bool _isOn = false;
  late AnimationController _animationController;
  late Animation<double> _heatAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );
    _heatAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleStove() {
    setState(() {
      _isOn = !_isOn;
    });
    
    if (_isOn) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: () async {
          print("🔥 GLOBÁLIS ÉRINTÉS!");
          print("🔥 _isOn = $_isOn");
          print("🔥 _heatAnimation.value = ${_heatAnimation.value}");
          
          // Ha be van kapcsolva és elég forró
          if (_isOn && _heatAnimation.value > 0.3) {
            try {
              bool? hasVibrator = await Vibration.hasVibrator();
              print("🔥 Van vibrátor: $hasVibrator");
              if (hasVibrator == true) {
                await Vibration.vibrate(duration: 500);
                print("🔥 VIBRÁCIÓ AKTIVÁLVA!");
              }
            } catch (e) {
              print("🔥 Vibráció hiba: $e");
            }
          } else {
            print("🔥 Vibráció feltételek: _isOn=$_isOn, heatValue=${_heatAnimation.value}");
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
                
                // Főtartalom
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Rezsó képek
                      Container(
                        width: MediaQuery.of(context).size.width * 1.2,
                        height: MediaQuery.of(context).size.width * 1.2,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Háttér kép
                            Container(
                              width: MediaQuery.of(context).size.width * 1.2,
                              height: MediaQuery.of(context).size.width * 1.2,
                              child: Image.asset(
                                'assets/images/Induction-Cooktops-Gear.png',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: MediaQuery.of(context).size.width * 1.2,
                                    height: MediaQuery.of(context).size.width * 1.2,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade400,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.kitchen,
                                      size: MediaQuery.of(context).size.width * 0.3,
                                      color: Colors.grey,
                                    ),
                                  );
                                },
                              ),
                            ),
                            // Fedő réteg
                            AnimatedBuilder(
                              animation: _heatAnimation,
                              builder: (context, child) {
                                final opacity = _isOn ? 1.0 - _heatAnimation.value : 1.0;
                                return Opacity(
                                  opacity: opacity,
                                  child: Container(
                                    width: MediaQuery.of(context).size.width * 1.2,
                                    height: MediaQuery.of(context).size.width * 1.2,
                                    child: Image.asset(
                                      'assets/images/Black.png',
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          width: MediaQuery.of(context).size.width * 1.2,
                                          height: MediaQuery.of(context).size.width * 1.2,
                                          decoration: BoxDecoration(
                                            color: Colors.black.withOpacity(opacity),
                                            shape: BoxShape.circle,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // Power gomb
                      GestureDetector(
                        onTap: _toggleStove,
                        child: Container(
                          width: 120,
                          height: 120,
                          child: Image.asset(
                            _isOn 
                              ? 'assets/images/Power_ON_Button.png'
                              : 'assets/images/Power_OFF_Button.png',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: _isOn ? Colors.red.shade600 : Colors.green.shade600,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  _isOn ? Icons.power_off : Icons.power,
                                  size: 50,
                                  color: Colors.white,
                                ),
                              );
                            },
                          ),
                        ),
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