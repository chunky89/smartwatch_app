import 'package:flutter/material.dart';

// --- Placeholder screens ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = TimeOfDay.now();
    final today = DateTime.now();
    final weekdayNames = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'
    ];
    final weekday = weekdayNames[today.weekday - 1];
    final dateString = '$weekday, ${today.month.toString().padLeft(2, '0')} ${today.day.toString().padLeft(2, '0')}, ${today.year}';
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Time Widget
          Card(
            color: Colors.blueGrey[900],
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Text(
                    now.format(context),
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(dateString, style: const TextStyle(fontSize: 18)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Weather Widget (placeholder)
          Card(
            color: Colors.blueGrey[800],
            child: ListTile(
              leading: const Icon(Icons.wb_sunny, size: 32, color: Colors.amber),
              title: const Text('Weather'),
              subtitle: const Text('25°C, Sunny'),
            ),
          ),
          const SizedBox(height: 16),
          // Quick Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _QuickActionButton(icon: Icons.volume_off, label: 'Mute'),
              _QuickActionButton(icon: Icons.volume_up, label: 'Unmute'),
              _QuickActionButton(icon: Icons.do_not_disturb, label: 'DND'),
              _QuickActionButton(icon: Icons.phone_android, label: 'Find'),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const _QuickActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(20),
            backgroundColor: Colors.blueGrey[700],
          ),
          onPressed: () {},
          child: Icon(icon, size: 28),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.notifications, size: 64, color: Colors.amber),
          const SizedBox(height: 16),
          const Text('No new notifications', style: TextStyle(fontSize: 20)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Quick Reply'),
          ),
        ],
      ),
    );
  }
}

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: Colors.green[900],
            child: ListTile(
              leading: const Icon(Icons.directions_walk, size: 32, color: Colors.white),
              title: const Text('Steps'),
              subtitle: const Text('3,245 today'),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.red[900],
            child: ListTile(
              leading: const Icon(Icons.favorite, size: 32, color: Colors.white),
              title: const Text('Heart Rate'),
              subtitle: const Text('72 bpm'),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.blueGrey[900],
            child: ListTile(
              leading: const Icon(Icons.nightlight_round, size: 32, color: Colors.white),
              title: const Text('Sleep'),
              subtitle: const Text('6h 45m (last night)'),
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(const SmartwatchApp());
}

class SmartwatchApp extends StatelessWidget {
  const SmartwatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smartwatch App',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _screens = <Widget>[
    HomeScreen(),
    NotificationsScreen(),
    HealthScreen(),
    StopwatchScreen(), // 👈 New Stopwatch screen
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _screens[_selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.notifications), label: 'Notifications'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Health'),
          NavigationDestination(icon: Icon(Icons.timer), label: 'Stopwatch'),
        ],
      ),
    );
  }
}

// --- StopwatchScreen and state at top-level ---
class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});

  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  bool _isRunning = false;
  Duration _elapsed = Duration.zero;
  late final Stopwatch _stopwatch;

  @override
  void initState() {
    super.initState();
    _stopwatch = Stopwatch();
  }

  void _startStop() {
    setState(() {
      if (_stopwatch.isRunning) {
        _stopwatch.stop();
        _isRunning = false;
      } else {
        _stopwatch.start();
        _isRunning = true;
        _tick();
      }
    });
  }

  void _reset() {
    setState(() {
      _stopwatch.reset();
      _elapsed = Duration.zero;
    });
  }

  void _tick() async {
    while (_stopwatch.isRunning) {
      await Future.delayed(const Duration(milliseconds: 100));
      setState(() {
        _elapsed = _stopwatch.elapsed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(_elapsed.inMinutes.remainder(60));
    final seconds = twoDigits(_elapsed.inSeconds.remainder(60));
    final milliseconds = twoDigits(_elapsed.inMilliseconds.remainder(1000) ~/ 10);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.timer, size: 64, color: Colors.amber),
          const SizedBox(height: 16),
          Text('$minutes:$seconds.$milliseconds', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _startStop,
                child: Text(_isRunning ? 'Stop' : 'Start'),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: _reset,
                child: const Text('Reset'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
