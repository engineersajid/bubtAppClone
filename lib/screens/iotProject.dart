import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

class IotProject extends StatefulWidget {
  const IotProject({Key? key}) : super(key: key);

  @override
  State<IotProject> createState() => _IotProjectState();
}

class _IotProjectState extends State<IotProject> {
  double heartRate = 72.0;
  double temperature = 36.5;
  int timeIndex = 1;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    _generateDummyData();
  }

  void _generateDummyData() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        heartRate = 60 + Random().nextDouble() * 40;
        temperature = 36.0 + Random().nextDouble() * 1.5;
        timeIndex++;
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Monitor",
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildDataCard("Heart Rate", heartRate, "BPM", Colors.red),
            const SizedBox(height: 16),
            _buildDataCard("Temperature", temperature, "°C", Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _buildDataCard(String title, double value, String unit, Color color) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                Text("${value.toStringAsFixed(1)} $unit",
                    style: TextStyle(
                        fontSize: 24,
                        color: color,
                        fontWeight: FontWeight.bold)),
              ],
            ),
            Icon(
              title == "Heart Rate" ? Icons.favorite : Icons.thermostat,
              color: color,
              size: 40,
            ),
          ],
        ),
      ),
    );
  }
}
