import 'package:flutter/material.dart';

class UnitConverterPage extends StatefulWidget {
  const UnitConverterPage({super.key});

  @override
  State<UnitConverterPage> createState() => _UnitConverterPageState();
}

class _UnitConverterPageState extends State<UnitConverterPage> {
  final TextEditingController _valueController = TextEditingController();
  String _conversionResult = '';
  String _selectedConversion = 'Meters → Kilometers';

  final List<String> _conversionOptions = [
    'Meters → Kilometers',
    'Kilometers → Meters',
    'Celsius → Fahrenheit',
    'Fahrenheit → Celsius',
  ];

  void _convert() {
    final text = _valueController.text.trim();
    final value = double.tryParse(text);
    if (value == null) {
      setState(() {
        _conversionResult = 'Please enter a valid number.';
      });
      return;
    }

    double result;
    String unit;
    switch (_selectedConversion) {
      case 'Meters → Kilometers':
        result = value / 1000;
        unit = 'km';
        break;
      case 'Kilometers → Meters':
        result = value * 1000;
        unit = 'm';
        break;
      case 'Celsius → Fahrenheit':
        result = value * 9 / 5 + 32;
        unit = '°F';
        break;
      case 'Fahrenheit → Celsius':
        result = (value - 32) * 5 / 9;
        unit = '°C';
        break;
      default:
        result = value;
        unit = '';
    }

    setState(() {
      _conversionResult =
          '${value.toString()} → ${result.toStringAsFixed(2)} $unit';
    });
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unit Converter')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Choose conversion type',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedConversion,
              items: _conversionOptions
                  .map(
                    (option) =>
                        DropdownMenuItem(value: option, child: Text(option)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedConversion = value;
                  });
                }
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _valueController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                labelText: 'Value to convert',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convert,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Convert'),
            ),
            const SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  _conversionResult.isEmpty
                      ? 'Conversion result will appear here'
                      : _conversionResult,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
