import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'dart:async';
import 'dart:math';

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
          itemCount: 2,
          itemBuilder: (context, index) {
            if (index == 0) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const StoveScreen()),
                  );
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
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.local_fire_department,
                        size: 48,
                        color: Colors.deepPurple,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Rezsó',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LevelScreen()),
                  );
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
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.straighten,
                        size: 48,
                        color: Colors.green,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Vízmérték',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
          },
        ),
      ),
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
      duration: const Duration(seconds: 10), // Bekapcsolás: 10 mp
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
      // Bekapcsolás: 10 másodperc
      _animationController.duration = const Duration(seconds: 10);
      _animationController.forward();
    } else {
      // Kikapcsolás: 15 másodperc
      _animationController.duration = const Duration(seconds: 15);
      _animationController.reverse();
    }
  }

  Future<void> _onHotAreaTouch() async {
    // Vibráljon ha:
    // 1. Be van kapcsolva ÉS már elég meleg (30% feletti melegedés)
    // 2. VAGY kikapcsolási folyamat alatt van (még mindig meleg)
    bool shouldVibrate = false;
    
    if (_isOn && _heatAnimation.value > 0.3) {
      // Bekapcsolt állapotban, ha már elég meleg
      shouldVibrate = true;
    } else if (!_isOn && _heatAnimation.value > 0.0) {
      // Kikapcsolási folyamat alatt, amíg még van melegedés
      shouldVibrate = true;
    }
    
    if (shouldVibrate) {
      try {
        await Vibration.vibrate(duration: 500);
        print("🔥 MELEG TERÜLET ÉRINTÉS - VIBRÁCIÓ!");
      } catch (e) {
        print("🔥 Vibráció hiba: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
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
                    GestureDetector(
                      onTap: _onHotAreaTouch,
                      child: Container(
                        width: MediaQuery.of(context).size.width * 1.2,
                        height: MediaQuery.of(context).size.width * 1.2,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Háttér indukciós főzőlap kép (120%-os nagyítás) - mindig látható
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
                            
                            // Black.png takarás - animált átlátszóság
                            AnimatedBuilder(
                              animation: _heatAnimation,
                              builder: (context, child) {
                                // A Black.png-nek mindig ellentétesen kell működnie a melegítéshez képest
                                // Amikor nincs melegítés (value = 0.0) → teljes takarás (opacity = 1.0)
                                // Amikor teljes melegítés (value = 1.0) → nincs takarás (opacity = 0.0)
                                double opacity = 1.0 - _heatAnimation.value;
                                
                                return Container(
                                  width: MediaQuery.of(context).size.width * 1.2,
                                  height: MediaQuery.of(context).size.width * 1.2,
                                  child: Opacity(
                                    opacity: opacity,
                                    child: Image.asset(
                                      'assets/images/Black.png',
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          width: MediaQuery.of(context).size.width * 1.2,
                                          height: MediaQuery.of(context).size.width * 1.2,
                                          color: Colors.black,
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
                    ),
                    
                    const SizedBox(height: 40),
                    
                    // Be/Ki kapcsoló gomb (Power_ON_button.png / Power_OFF_Button.png)
                    GestureDetector(
                      onTap: _toggleStove,
                      child: Container(
                        width: 120,
                        height: 120,
                        child: Image.asset(
                          // Ha ki van kapcsolva: Power_OFF_Button.png
                          // Ha be van kapcsolva: Power_ON_Button.png  
                          !_isOn 
                            ? 'assets/images/Power_OFF_Button.png' 
                            : 'assets/images/Power_ON_Button.png',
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
    );
  }
}

class LevelScreen extends StatefulWidget {
  const LevelScreen({super.key});

  @override
  State<LevelScreen> createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> {
  StreamSubscription<AccelerometerEvent>? _accelerometerSubscription;
  double _pitchAngle = 0.0; // Előre-hátra dőlés (X tengely)
  double _rollAngle = 0.0;  // Oldal dőlés (Y tengely)
  bool _isLevel = false;    // Vízszintes-e a telefon
  
  // Szűrési paraméterek a stabilabb leolvasáshoz
  static const double _sensitivity = 0.5; // Fokokban, mennyire legyen érzékeny
  static const int _maxSamples = 5;       // Hány mintát átlagoljunk (csökkentve a gyorsaságért)
  static const double _lowPassAlpha = 0.3; // Low-pass filter erőssége (növelve a gyorsaságért)
  List<double> _pitchSamples = [];
  List<double> _rollSamples = [];
  
  // Utolsó frissítés ideje a throttling-hez
  DateTime _lastUpdate = DateTime.now();

  @override
  void initState() {
    super.initState();
    // Rögzítjük a képernyőt portré módban
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    _startListening();
  }

  @override
  void dispose() {
    _accelerometerSubscription?.cancel();
    // Visszaállítjuk az alapértelmezett orientációkat
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  void _startListening() {
    _accelerometerSubscription = accelerometerEvents.listen((AccelerometerEvent event) {
      // Throttling: csak 16ms-enként frissítünk (60 FPS)
      DateTime now = DateTime.now();
      if (now.difference(_lastUpdate).inMilliseconds < 16) {
        return;
      }
      _lastUpdate = now;
      
      setState(() {
        // Gyorsulásmérő adatok alapján szögek számítása
        // event.x: oldalsó dőlés, event.y: előre-hátra dőlés, event.z: gravitáció
        
        // Radiánból fokba való átalakítás
        double rawPitch = atan2(-event.y, sqrt(event.x * event.x + event.z * event.z)) * 180 / pi;
        double rawRoll = atan2(event.x, sqrt(event.y * event.y + event.z * event.z)) * 180 / pi;
        
        // Low-pass filter alkalmazása a simításért
        if (_pitchSamples.isNotEmpty) {
          rawPitch = _lowPassAlpha * rawPitch + (1 - _lowPassAlpha) * _pitchSamples.last;
          rawRoll = _lowPassAlpha * rawRoll + (1 - _lowPassAlpha) * _rollSamples.last;
        }
        
        // Mintákat gyűjtünk az további simításhoz
        _pitchSamples.add(rawPitch);
        _rollSamples.add(rawRoll);
        
        if (_pitchSamples.length > _maxSamples) {
          _pitchSamples.removeAt(0);
          _rollSamples.removeAt(0);
        }
        
        // Mozgóátlag számítása
        _pitchAngle = _pitchSamples.reduce((a, b) => a + b) / _pitchSamples.length;
        _rollAngle = _rollSamples.reduce((a, b) => a + b) / _rollSamples.length;
        
        // Vízszintes-e? (mindkét szög kisebb legyen mint a megadott érzékenység)
        _isLevel = _pitchAngle.abs() < _sensitivity && _rollAngle.abs() < _sensitivity;
      });
    });
  }

  Color _getLevelColor() {
    if (_isLevel) {
      return Colors.green;
    } else if (_pitchAngle.abs() > 5 || _rollAngle.abs() > 5) {
      return Colors.red;
    } else {
      return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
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
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      
                      // Címsor
                      Text(
                        'Vízmérték',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Állapot kijelző
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: _getLevelColor(),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _isLevel ? 'VÍZSZINTES' : 'DŐLT',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Vízmérték buborék vizualizáció
                      Container(
                        width: 280,
                        height: 280,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 2),
                          borderRadius: BorderRadius.circular(140),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Középpontot jelző kereszt
                            Container(
                              width: 40,
                              height: 2,
                              color: Colors.white.withOpacity(0.5),
                            ),
                            Container(
                              width: 2,
                              height: 40,
                              color: Colors.white.withOpacity(0.5),
                            ),
                            
                            // Célzó körök
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            Container(
                              width: 200,
                              height: 200,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                                borderRadius: BorderRadius.circular(100),
                              ),
                            ),
                            
                            // Mozgó buborék
                            Transform.translate(
                              offset: Offset(
                                _rollAngle * 4, // Oldal irányú dőlés (X pozíció)
                                _pitchAngle * 4, // Előre-hátra dőlés (Y pozíció)
                              ),
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: _getLevelColor(),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _getLevelColor().withOpacity(0.5),
                                      blurRadius: 10,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Számértékek
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              const Text(
                                'Előre-hátra',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '${_pitchAngle.toStringAsFixed(1)}°',
                                style: TextStyle(
                                  color: _getLevelColor(),
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              const Text(
                                'Oldal',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '${_rollAngle.toStringAsFixed(1)}°',
                                style: TextStyle(
                                  color: _getLevelColor(),
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Linearikus mutatók
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Előre-hátra mutató
                          Container(
                            width: 150,
                            height: 40,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 150,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                                Container(
                                  width: 2,
                                  height: 20,
                                  color: Colors.white,
                                ),
                              Transform.translate(
                                offset: Offset(_pitchAngle * 1.5, 0),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 50),
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: _getLevelColor(),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                              ],
                            ),
                          ),
                          
                          // Oldal mutató
                          Container(
                            width: 40,
                            height: 150,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 6,
                                  height: 150,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                                Container(
                                  width: 20,
                                  height: 2,
                                  color: Colors.white,
                                ),
                              Transform.translate(
                                offset: Offset(0, _rollAngle * 1.5),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 100),
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: _getLevelColor(),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}