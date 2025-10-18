import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:audioplayers/audioplayers.dart';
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
          itemCount: 5,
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
            } else if (index == 1) {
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
            } else {
              return GestureDetector(
                onTap: () {
                  if (index == 2) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const BeerCoasterScreen()),
                    );
                  } else if (index == 3) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RulerScreen()),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const DrinkScreen()),
                    );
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
                        index == 2 ? Icons.sports_bar : (index == 3 ? Icons.straighten_sharp : Icons.local_drink),
                        size: 48,
                        color: index == 2 ? Colors.amber : (index == 3 ? Colors.blue : Colors.cyan),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        index == 2 ? 'Söralátét' : (index == 3 ? 'Vonalzó' : 'Ital'),
                        style: const TextStyle(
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
    // Képernyő forgatás letiltása
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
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
    // Képernyő forgatás visszaállítása
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitDown,
    ]);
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
  bool _isLandscapeMode = false; // Landscape mód állapota
  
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
    // Alapértelmezés szerint csak portrait módokat engedélyezünk
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    _startListening();
  }
  
  void _toggleOrientation() async {
    setState(() {
      _isLandscapeMode = !_isLandscapeMode;
    });
    
    if (_isLandscapeMode) {
      // Landscape módra váltás
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      // Portrait módra váltás
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    }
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
        
        // Egyszerűbb megoldás: ne transzformáljuk a koordinátákat,
        // csak adjunk hozzá 90 fokot a pitch szöghöz landscape módban
        double adjustedX = event.x;
        double adjustedY = event.y;
        
        // Szögek számítása az eredeti koordinátákkal
        double rawPitch = atan2(-adjustedY, sqrt(adjustedX * adjustedX + event.z * event.z)) * 180 / pi;
        double rawRoll = atan2(adjustedX, sqrt(adjustedY * adjustedY + event.z * event.z)) * 180 / pi;
        
        // Landscape módban a koordinátákat úgy transzformáljuk, 
        // hogy a telefon oldalán állva legyen vízszintes
        if (_isLandscapeMode) {
          // A telefon oldalán állva: csak a Roll értéke számít, Pitch irreleváns
          rawPitch = 0.0;  // Pitch értékét nullázzuk landscape módban
          rawRoll = atan2(event.y, sqrt(event.x * event.x + event.z * event.z)) * 180 / pi;
        }
        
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
        
        // Vízszintes-e? 
        if (_isLandscapeMode) {
          // Landscape módban csak a Roll értéke számít
          _isLevel = _rollAngle.abs() < _sensitivity;
        } else {
          // Portrait módban mindkét szög kisebb legyen mint a megadott érzékenység
          _isLevel = _pitchAngle.abs() < _sensitivity && _rollAngle.abs() < _sensitivity;
        }
      });
    });
  }

  Color _getLevelColor() {
    if (_isLevel) {
      return Colors.green;
    } else {
      // Landscape módban csak Roll értéket vizsgálunk
      if (_isLandscapeMode) {
        return _rollAngle.abs() > 5 ? Colors.red : Colors.orange;
      } else {
        // Portrait módban mindkét értéket vizsgáljuk
        return (_pitchAngle.abs() > 5 || _rollAngle.abs() > 5) ? Colors.red : Colors.orange;
      }
    }
  }

  Widget _buildPortraitLayout() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        
        // Címsor
        Text(
          'Vízmérték',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        const SizedBox(height: 10),
        
        // Útmutató szöveg
        Text(
          _isLandscapeMode 
            ? 'Landscape mód aktív!\nKoordináták átalakítva\nTegye a telefon hátulját a mérési felületre'
            : 'Tegye a telefon hátulját\na mérési felületre',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: _isLandscapeMode ? Colors.green : Colors.white70,
            fontSize: 14,
            fontWeight: FontWeight.normal,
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
        _buildLevelVisualization(280, 280),
        
        const SizedBox(height: 30),
        
        // Szög kijelzők
        _buildAngleDisplays(),
        
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildLandscapeLayout() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Bal oldal: Vízmérték buborék vizualizáció (nagyobb)
          Expanded(
            flex: 3,
            child: Center(
              child: _buildLevelVisualization(250, 250),
            ),
          ),
          
          const SizedBox(width: 20),
          
          // Jobb oldal: Címsor, szövegek és állapot
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Címsor
                Text(
                  'Vízmérték',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Útmutató szöveg
                Text(
                  'Landscape mód aktív!\nTegye a telefon bal oldalát\na mérési felületre',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Állapot kijelző
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  decoration: BoxDecoration(
                    color: _getLevelColor(),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    _isLevel ? 'VÍZSZINTES' : 'DŐLT',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Szög kijelzők (kisebb)
                _buildAngleDisplays(isCompact: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelVisualization(double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 2),
        borderRadius: BorderRadius.circular(width / 2),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Külső körvonalak
          Container(
            width: width * 0.9,
            height: height * 0.9,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
              borderRadius: BorderRadius.circular(width * 0.45),
            ),
          ),
          Container(
            width: width * 0.7,
            height: height * 0.7,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
              borderRadius: BorderRadius.circular(width * 0.35),
            ),
          ),
          
          // Kereszt vonalak
          Container(
            width: width * 0.9,
            height: 1,
            color: Colors.white.withOpacity(0.5),
          ),
          Container(
            width: 1,
            height: height * 0.9,
            color: Colors.white.withOpacity(0.5),
          ),
          
          // Központi buborék
          Transform.translate(
            offset: Offset(_rollAngle * 1.5, _pitchAngle * 1.5),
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
    );
  }

  Widget _buildAngleDisplays({bool isCompact = false}) {
    final fontSize = isCompact ? 12.0 : 16.0;
    final spacing = isCompact ? 8.0 : 15.0;
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Pitch szög
        Column(
          children: [
            Text(
              _isLandscapeMode ? 'Pitch*' : 'Pitch',
              style: TextStyle(
                color: _isLandscapeMode ? Colors.green : Colors.white70,
                fontSize: fontSize - 2,
              ),
            ),
            SizedBox(height: spacing / 2),
            Text(
              '${_pitchAngle.toStringAsFixed(1)}°',
              style: TextStyle(
                color: Colors.white,
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        
        // Roll szög
        Column(
          children: [
            Text(
              _isLandscapeMode ? 'Roll*' : 'Roll',
              style: TextStyle(
                color: _isLandscapeMode ? Colors.green : Colors.white70,
                fontSize: fontSize - 2,
              ),
            ),
            SizedBox(height: spacing / 2),
            Text(
              '${_rollAngle.toStringAsFixed(1)}°',
              style: TextStyle(
                color: Colors.white,
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Orientáció detektálása
    final orientation = MediaQuery.of(context).orientation;
    final isLandscape = orientation == Orientation.landscape;
    
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.black,
        child: SafeArea(
          child: Stack(
            children: [
              // Főtartalom - responsive layout
              Center(
                child: SingleChildScrollView(
                  child: isLandscape ? _buildLandscapeLayout() : _buildPortraitLayout(),
                ),
              ),
              
              // Vissza gomb - legfelső rétegen
              Positioned(
                top: 20,
                left: 20,
                child: IconButton(
                  onPressed: () {
                    print("Vissza gomb megnyomva!"); // Debug
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 28,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black.withOpacity(0.5),
                    padding: const EdgeInsets.all(8),
                  ),
                ),
              ),
              
              // Forgatás gomb - legfelső rétegen
              Positioned(
                top: 20,
                right: 20,
                child: IconButton(
                  onPressed: _toggleOrientation,
                  icon: Icon(
                    _isLandscapeMode ? Icons.screen_lock_portrait : Icons.screen_lock_landscape,
                    color: Colors.white,
                    size: 28,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: _isLandscapeMode ? Colors.green.withOpacity(0.7) : Colors.blue.withOpacity(0.7),
                    padding: const EdgeInsets.all(8),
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

class BeerCoasterScreen extends StatefulWidget {
  const BeerCoasterScreen({super.key});

  @override
  State<BeerCoasterScreen> createState() => _BeerCoasterScreenState();
}

class _BeerCoasterScreenState extends State<BeerCoasterScreen> {
  int _currentCoasterIndex = 0;
  final int _totalCoasters = 16; // 1.png-től 16.png-ig
  
  @override
  void initState() {
    super.initState();
    // Képernyő forgatás letiltása
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  @override
  void dispose() {
    // Képernyő forgatás visszaállítása
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }
  
  void _previousCoaster() {
    setState(() {
      _currentCoasterIndex = (_currentCoasterIndex - 1 + _totalCoasters) % _totalCoasters;
    });
  }
  
  void _nextCoaster() {
    setState(() {
      _currentCoasterIndex = (_currentCoasterIndex + 1) % _totalCoasters;
    });
  }
  
  String get _currentCoasterPath {
    String path = 'assets/images/söralátétek/${_currentCoasterIndex + 1}.png';
    print('Aktuális söralátét elérési út: $path');
    return path;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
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
                    color: Colors.black,
                    size: 28,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey.withOpacity(0.2),
                    padding: const EdgeInsets.all(8),
                  ),
                ),
              ),
              
              // Söralátét számláló
              Positioned(
                top: 20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    '${_currentCoasterIndex + 1} / $_totalCoasters',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              
              // Főtartalom
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Söralátét kép - nagyobb méret
                    Container(
                      width: MediaQuery.of(context).size.width * 0.95,
                      height: MediaQuery.of(context).size.width * 0.95,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          _currentCoasterPath,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            print('Hiba a kép betöltésekor: $_currentCoasterPath');
                            print('Hiba részletei: $error');
                            return Container(
                              width: MediaQuery.of(context).size.width * 0.95,
                              height: MediaQuery.of(context).size.width * 0.95,
                              decoration: BoxDecoration(
                                color: Colors.amber.shade200,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.amber, width: 2),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.sports_bar,
                                    size: MediaQuery.of(context).size.width * 0.2,
                                    color: Colors.amber.shade700,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Söralátét ${_currentCoasterIndex + 1}',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.amber.shade700,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    'Kép nem található',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.amber.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 60),
                    
                    // Navigációs gombok - lejjebb helyezve
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Előző gomb
                        GestureDetector(
                          onTap: _previousCoaster,
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.amber.withOpacity(0.8),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios,
                              color: Colors.black,
                              size: 24,
                            ),
                          ),
                        ),
                        
                        // Következő gomb
                        GestureDetector(
                          onTap: _nextCoaster,
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.amber.withOpacity(0.8),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 24,
                            ),
                          ),
                        ),
                      ],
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

class RulerScreen extends StatefulWidget {
  const RulerScreen({super.key});

  @override
  State<RulerScreen> createState() => _RulerScreenState();
}

class _RulerScreenState extends State<RulerScreen> {
  bool _isWoodRuler = true; // true = fa vonalzó, false = fém vonalzó
  
  @override
  void initState() {
    super.initState();
    // Képernyő forgatás letiltása
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  @override
  void dispose() {
    // Képernyő forgatás visszaállítása
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }
  
  void _toggleRulerType() {
    setState(() {
      _isWoodRuler = !_isWoodRuler;
    });
  }
  
  String get _currentRulerPath {
    return _isWoodRuler 
        ? 'assets/images/vonalzok/fa-vonalzo.png'
        : 'assets/images/vonalzok/fem-vonalzo.png';
  }
  
  String get _rulerTypeName {
    return _isWoodRuler ? 'Fa vonalzó' : 'Fém vonalzó';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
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
                    color: Colors.black,
                    size: 28,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey.withOpacity(0.2),
                    padding: const EdgeInsets.all(8),
                  ),
                ),
              ),
              
              // Vonalzó típus váltó gomb - nagyobb és jobban látható
              Positioned(
                top: 20,
                right: 20,
                child: GestureDetector(
                  onTap: _toggleRulerType,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: _isWoodRuler ? Colors.brown : Colors.blueGrey,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _isWoodRuler ? Icons.park : Icons.hardware,
                          color: Colors.white,
                          size: 22,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _isWoodRuler ? 'FA VONALZÓ' : 'FÉM VONALZÓ',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Vonalzó kép - közelebb a jobb szélhez
              Positioned(
                right: 10, // Közelebb a szélhez (pozitív érték = befelé)
                top: 100, // Kicsit lejjebb, hogy ne ütközzön a vissza gombbal
                bottom: 80,
                child: Container(
                  width: 1000, // Méret változatlan
                  child: Align(
                    alignment: Alignment.centerRight, // Jobb szélre igazítva
                    child: Transform.rotate(
                      angle: 1.5708, // 90 fok radiánban (π/2) - függőleges
                      child: Container(
                        width: MediaQuery.of(context).size.height - 160, // Képernyő magasság - margók
                        height: 1200, // MAXIMÁLIS vonalzó vastagság
                        child: Transform.rotate(
                          angle: _isWoodRuler ? 0 : 3.14159, // Fém vonalzó esetén 180 fok (π radián)
                          child: Image.asset(
                            _currentRulerPath,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                            print('Hiba a vonalzó kép betöltésekor: $_currentRulerPath');
                            print('Hiba részletei: $error');
                            return Container(
                              decoration: BoxDecoration(
                                color: _isWoodRuler ? Colors.brown.shade200 : Colors.grey.shade300,
                                border: Border.all(
                                  color: _isWoodRuler ? Colors.brown : Colors.grey,
                                  width: 10, // Még vastagabb border (8-ról 10-re)
                                ),
                                borderRadius: BorderRadius.circular(20), // Nagyobb radius
                              ),
                              child: Center(
                                child: Text(
                                  _rulerTypeName,
                                  style: TextStyle(
                                    color: _isWoodRuler ? Colors.brown.shade700 : Colors.grey.shade700,
                                    fontSize: 56, // MAXIMÁLIS szöveg (48-ról 56-ra)
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    ),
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

class DrinkScreen extends StatefulWidget {
  const DrinkScreen({super.key});

  @override
  State<DrinkScreen> createState() => _DrinkScreenState();
}

class _DrinkScreenState extends State<DrinkScreen> with TickerProviderStateMixin {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _selectedDrink;
  bool _isConsuming = false;
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;

  final Map<String, String> _drinks = {
    'Sör': 'assets/images/italok/sor.jpg',
    'Coca Cola': 'assets/images/italok/cola.png',
    'Fanta': 'assets/images/italok/fanta.jpg',
    'Víz': 'assets/images/italok/water.jpg',
  };

  @override
  void initState() {
    super.initState();
    // Képernyő forgatás letiltása
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _slideAnimation = Tween<double>(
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
    _audioPlayer.dispose();
    // Képernyő forgatás visszaállítása
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  Future<void> _playBurpSound() async {
    final Random random = Random();
    final int burpNumber = random.nextInt(6) + 1; // 1-6
    try {
      await _audioPlayer.play(AssetSource('images/italok/sounds/Burp$burpNumber.mp3'));
    } catch (e) {
      // Ha nem sikerült a hang lejátszása, csak folytatjuk
      print('Sound playback error: $e');
    }
  }

  Future<void> _consumeDrink() async {
    if (_selectedDrink == null || _isConsuming) return;

    setState(() {
      _isConsuming = true;
    });

    // Lecsúszás animáció
    await _animationController.forward();
    
    // Burp hang lejátszása
    await _playBurpSound();

    // Csak a hang lejátszása után térünk vissza
    await Future.delayed(const Duration(milliseconds: 1000));
    
    _animationController.reset();
    setState(() {
      _isConsuming = false;
      _selectedDrink = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Ital'),
        backgroundColor: Colors.cyan.shade400,
        foregroundColor: Colors.white,
      ),
      body: _selectedDrink == null ? _buildDrinkSelection() : _buildDrinkDisplay(),
    );
  }

  Widget _buildDrinkSelection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            'Válassz egy italt:',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.cyan,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _drinks.length,
              itemBuilder: (context, index) {
                final drinkName = _drinks.keys.elementAt(index);
                final imagePath = _drinks.values.elementAt(index);
                
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDrink = drinkName;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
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
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              imagePath,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            drinkName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrinkDisplay() {
    return GestureDetector(
      onTap: _consumeDrink,
      onLongPress: () {
        // Hosszú nyomásra visszamegyünk a választáshoz
        setState(() {
          _selectedDrink = null;
        });
      },
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.black,
        child: AnimatedBuilder(
          animation: _slideAnimation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _slideAnimation.value * MediaQuery.of(context).size.height),
              child: Image.asset(
                _drinks[_selectedDrink]!,
                fit: BoxFit.cover, // Teljes képernyőt kitölti
                width: double.infinity,
                height: double.infinity,
              ),
            );
          },
        ),
      ),
    );
  }
}