
import 'dart:async';
import 'package:flutter/material.dart';

class WeatherIcon extends StatefulWidget {
  final double temperature;

  const WeatherIcon({
    super.key,
    required this.temperature,
  });

  @override
  State<WeatherIcon> createState() => _WeatherIconState();
}

class _WeatherIconState extends State<WeatherIcon> {
  Timer? timer;

  double verticalPosition = 0;
  bool movingUp = true;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(
      const Duration(milliseconds: 500),
      (timer) {
        setState(() {
          if (movingUp) {
            verticalPosition = -15;
          } else {
            verticalPosition = 0;
          }

          movingUp = !movingUp;
        });
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    IconData icon;

    if (widget.temperature >= 30) {
      icon = Icons.wb_sunny;
    } else if (widget.temperature >= 15) {
      icon = Icons.cloud;
    } else {
      icon = Icons.ac_unit;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      transform: Matrix4.translationValues(
        0,
        verticalPosition,
        0,
      ),
      child: Icon(
        icon,
        size: 70,
        color: Colors.orange,
      ),
    );
  }
}
