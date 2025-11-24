import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Container Configurator',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: const ConfiguratorHome(),
    );
  }
}

class ConfiguratorHome extends StatefulWidget {
  const ConfiguratorHome({super.key});

  @override
  State<ConfiguratorHome> createState() => _ConfiguratorHomeState();
}

class _ConfiguratorHomeState extends State<ConfiguratorHome> {
  double _width = 120.0;
  double _height = 80.0;
  double _radius = 24.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LabeledSlider(
              label: 'Width',
              value: _width,
              min: 20,
              max: 300,
              onChanged: (v) => setState(() => _width = v),
            ),
            const SizedBox(height: 6),
            LabeledSlider(
              label: 'Height',
              value: _height,
              min: 20,
              max: 300,
              onChanged: (v) => setState(() => _height = v),
            ),
            const SizedBox(height: 6),
            LabeledSlider(
              label: 'Radius',
              value: _radius,
              min: 0,
              max: 150,
              onChanged: (v) => setState(() => _radius = v),
            ),

            const SizedBox(height: 24),
            Center(
              child: Container(
                width: _width,
                height: _height,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(_radius),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class LabeledSlider extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  const LabeledSlider({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 16)),
            Text(value.toStringAsFixed(2),
                style: const TextStyle(fontSize: 14, color: Colors.black54)),
          ],
        ),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          onChanged: onChanged,
          activeColor: Colors.purple,
        ),
      ],
    );
  }
}