import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LaunchController(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LaunchController extends StatefulWidget {
  const LaunchController({super.key});

  @override
  State<LaunchController> createState() => _LaunchControllerState();
}

class _LaunchControllerState extends State<LaunchController> {
  int _counter = 0;

 
  bool _liftoffDialogShown = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _setCounter(int newValue) {
    final int clamped = newValue.clamp(0, 100);

    final bool reachedLiftoffNow = (clamped == 100 && _counter != 100);

    setState(() {
      _counter = clamped;

      if (_counter < 100) _liftoffDialogShown = false;
    });

    if (reachedLiftoffNow && !_liftoffDialogShown) {
      _liftoffDialogShown = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('🚀 Launch Successful!'),
            content: const Text('LIFTOFF! The rocket has reached full fuel (100).'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Awesome'),
              ),
            ],
          ),
        );
      });
    }
  }

  Color _statusColor(int value) {
    if (value == 0) return Colors.red;
    if (value <= 50) return Colors.orange; // 1–50
    return Colors.green; // 51–100 
  }

  @override
  Widget build(BuildContext context) {
    final Color status = _statusColor(_counter);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display panel
            Center(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  color: status.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: status, width: 2),
                ),
                child: Center(
                  child: Text(
                    _counter == 100 ? 'LIFTOFF!' : '$_counter',
                    style: TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.bold,
                      color: status,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            // Slider (0..100)
            Slider(
              min: 0,
              max: 100,
              divisions: 100,
              value: _counter.toDouble(),
              onChanged: (double value) {
                _setCounter(value.toInt());
              },
              activeColor: Colors.blue,
              inactiveColor: Colors.grey,
            ),

            const SizedBox(height: 16),

            // Buttons row
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _setCounter(_counter + 1), // Ignite
                  icon: const Icon(Icons.local_fire_department),
                  label: const Text('Ignite'),
                ),
                ElevatedButton.icon(
                  onPressed: () => _setCounter(_counter - 1), // Decrement (won’t go below 0)
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrement'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _setCounter(0), // Reset
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Text(
              _counter == 0
                  ? 'Status: Idle (0)'
                  : _counter == 100
                      ? 'Status: Launch Sequence Complete (100)'
                      : 'Status: Fueling... ($_counter)',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}