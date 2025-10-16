import 'package:flutter/material.dart';
import 'dart:math'; // Pentru a folosi constanta pi

void main() {
  runApp(const MyApp());
}

enum ConversionType { degreesToRadians, radiansToDegrees }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Convertor Unghiuri',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const AngleConverterScreen(),
    );
  }
}

class AngleConverterScreen extends StatefulWidget {
  const AngleConverterScreen({super.key});

  @override
  State<AngleConverterScreen> createState() => _AngleConverterScreenState();
}

class _AngleConverterScreenState extends State<AngleConverterScreen> {
  final TextEditingController _angleController = TextEditingController();

  ConversionType _conversionType = ConversionType.degreesToRadians;

  String _result = '';

  void _convertAngle() {
    final double? angle = double.tryParse(_angleController.text);

    if (angle == null) {
      setState(() {
        _result = 'Eroare: Introduceți o valoare numerică validă.';
      });
      return;
    }

    double convertedValue;
    String unit;

    if (_conversionType == ConversionType.degreesToRadians) {
      convertedValue = angle * (pi / 180.0);
      unit = ' radiani';
    } else {
      convertedValue = angle * (180.0 / pi);
      unit = ' grade';
    }

    setState(() {
      _result = 'Rezultat: ${convertedValue.toStringAsFixed(4)}$unit';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Convertor Unghiuri'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TextField(
              controller: _angleController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Valoarea Unghiului',
                hintText: 'Ex: 90 sau 3.14159',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Alegeți tipul de conversie:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            RadioListTile<ConversionType>(
              title: const Text('Grade (° / deg) în Radiani (rad)'),
              value: ConversionType.degreesToRadians,
              groupValue: _conversionType,
              onChanged: (ConversionType? value) {
                setState(() {
                  _conversionType = value!;
                  _result = '';
                });
              },
            ),

            RadioListTile<ConversionType>(
              title: const Text('Radiani (rad) în Grade (° / deg)'),
              value: ConversionType.radiansToDegrees,
              groupValue: _conversionType,
              onChanged: (ConversionType? value) {
                setState(() {
                  _conversionType = value!;
                  _result = '';
                });
              },
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: _convertAngle,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                'CONVERTEȘTE',
                style: TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Text(
                _result.isEmpty ? 'Rezultat: Așteaptă introducerea...' : _result,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _result.startsWith('Eroare') ? Colors.red : Colors.blue.shade800,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _angleController.dispose();
    super.dispose();
  }
}