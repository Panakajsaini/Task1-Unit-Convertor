import 'package:flutter/material.dart';

void main() {
  runApp(const UnitConverterApp());
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Unit Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ConverterScreen(),
    );
  }
}

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  // Controller to get text from the input field
  final TextEditingController _inputController = TextEditingController();

  double? _result;
  String _fromUnit = 'Centimeters';
  String _toUnit = 'Meters';

  // Available units in our dropdowns
  final List<String> _units = ['Centimeters', 'Meters', 'Grams', 'Kilograms'];

  TextAlign? get CenterText => null;

  void _convert() {
    final double? inputValue = double.tryParse(_inputController.text);

    if (inputValue == null) {
      setState(() {
        _result = null;
      });
      return;
    }

    double calculatedResult = 0.0;

    // Logic for Length Conversion
    if (_fromUnit == 'Centimeters' && _toUnit == 'Meters') {
      calculatedResult = inputValue / 100.0;
    } else if (_fromUnit == 'Meters' && _toUnit == 'Centimeters') {
      calculatedResult = inputValue * 100.0;
    }
    // Logic for Weight Conversion
    else if (_fromUnit == 'Grams' && _toUnit == 'Kilograms') {
      calculatedResult = inputValue / 1000.0;
    } else if (_fromUnit == 'Kilograms' && _toUnit == 'Grams') {
      calculatedResult = inputValue * 1000.0;
    }
    // If they choose mismatched units (e.g., Centimeters to Grams) or identical units
    else {
      calculatedResult = inputValue;
    }

    setState(() {
      _result = calculatedResult;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Unit Converter'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade100,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Input Field
            TextField(
              controller: _inputController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Enter Value',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // 2. Dropdowns Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // From Dropdown
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _fromUnit,
                    decoration: const InputDecoration(labelText: 'From'),
                    items: _units.map((String unit) {
                      return DropdownMenuItem<String>(value: unit, child: Text(unit));
                    }).toList(),
                    onChanged: (value) => setState(() => _fromUnit = value!),
                  ),
                ),
                const SizedBox(width: 20),
                // To Dropdown
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _toUnit,
                    decoration: const InputDecoration(labelText: 'To'),
                    items: _units.map((String unit) {
                      return DropdownMenuItem<String>(value: unit, child: Text(unit));
                    }).toList(),
                    onChanged: (value) => setState(() => _toUnit = value!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // 3. Convert Button
            ElevatedButton(
              onPressed: _convert,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Convert', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 30),

            // 4. Result Display
            Center(
              child: Text(
                _result != null
                    ? 'Result: $_result $_toUnit'
                    : 'Enter a valid number and select compatible units',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: CenterText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}