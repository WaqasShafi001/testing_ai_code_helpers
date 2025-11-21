import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class ColorPickerScreen extends StatefulWidget {
  final String colorType;

  const ColorPickerScreen({Key? key, required this.colorType}) : super(key: key);

  @override
  State<ColorPickerScreen> createState() => _ColorPickerScreenState();
}

class _ColorPickerScreenState extends State<ColorPickerScreen> {
  late Color selectedColor;

  final List<Color> presetColors = [
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.deepPurple,
    Colors.indigo,
    Colors.blue,
    Colors.lightBlue,
    Colors.cyan,
    Colors.teal,
    Colors.green,
    Colors.lightGreen,
    Colors.lime,
    Colors.yellow,
    Colors.amber,
    Colors.orange,
    Colors.deepOrange,
    Colors.brown,
    Colors.grey,
    Colors.blueGrey,
    Colors.black,
  ];

  @override
  void initState() {
    super.initState();
    final themeProvider = context.read<ThemeProvider>();
    selectedColor = _getColorForType(themeProvider);
  }

  Color _getColorForType(ThemeProvider provider) {
    switch (widget.colorType) {
      case 'primary':
        return provider.primaryColor;
      case 'accent':
        return provider.accentColor;
      case 'background':
        return provider.backgroundColor;
      default:
        return Colors.blue;
    }
  }

  Future<void> _applyColor() async {
    final themeProvider = context.read<ThemeProvider>();
    switch (widget.colorType) {
      case 'primary':
        await themeProvider.setPrimaryColor(selectedColor);
        break;
      case 'accent':
        await themeProvider.setAccentColor(selectedColor);
        break;
      case 'background':
        await themeProvider.setBackgroundColor(selectedColor);
        break;
    }
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pick ${widget.colorType.capitalizeFirst()} Color'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Preview',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                color: selectedColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: selectedColor.withOpacity(0.3),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  '#${selectedColor.value.toRadixString(16).substring(2).toUpperCase()}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _getContrastColor(selectedColor),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Preset Colors',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: presetColors.length,
              itemBuilder: (context, index) {
                final color = presetColors[index];
                final isSelected = color.value == selectedColor.value;
                return GestureDetector(
                  onTap: () => setState(() => selectedColor = color),
                  child: Container(
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(8),
                      border: isSelected
                          ? Border.all(color: Colors.black, width: 3)
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.3),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white)
                        : null,
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _applyColor,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: selectedColor,
                ),
                child: Text(
                  'Apply Color',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _getContrastColor(selectedColor),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getContrastColor(Color color) {
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}

extension on String {
  String capitalizeFirst() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
