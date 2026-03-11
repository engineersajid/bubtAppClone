import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';

class TimerWatchMaking extends StatefulWidget {
  const TimerWatchMaking({super.key});

  @override
  State<TimerWatchMaking> createState() => _TimerWatchMakingState();
}

class _TimerWatchMakingState extends State<TimerWatchMaking> {
  String currentTime = '';
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      updateTime();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void updateTime() {
    if (!mounted) return;
    setState(() {
      // Corrected DateFormat string
      currentTime = DateFormat("EEEE, hh:mm:ss a").format(DateTime.now());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.indigo,
            borderRadius: BorderRadius.circular(15),
          ),
          padding:
              const EdgeInsets.all(16), // Added padding for better appearance
          child: SelectableText(
            'Today: $currentTime',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}
