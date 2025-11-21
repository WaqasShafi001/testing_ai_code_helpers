import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import 'color_picker_screen.dart';
import 'buttons_showcase_screen.dart';
import 'cards_showcase_screen.dart';
import 'input_showcase_screen.dart';
import 'dialogs_showcase_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Theme Picker'),
        elevation: 0,
      ),
      body: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Current Theme Colors',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                _buildColorCard(
                  'Primary Color',
                  themeProvider.primaryColor,
                  () => _navigateToColorPicker(context, 'primary'),
                ),
                const SizedBox(height: 16),
                _buildColorCard(
                  'Accent Color',
                  themeProvider.accentColor,
                  () => _navigateToColorPicker(context, 'accent'),
                ),
                const SizedBox(height: 16),
                _buildColorCard(
                  'Background Color',
                  themeProvider.backgroundColor,
                  () => _navigateToColorPicker(context, 'background'),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Component Showcase',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildNavigationButton(
                  context,
                  'Buttons Showcase',
                  Icons.touch_app,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ButtonsShowcaseScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _buildNavigationButton(
                  context,
                  'Cards Showcase',
                  Icons.credit_card,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CardsShowcaseScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _buildNavigationButton(
                  context,
                  'Input Fields Showcase',
                  Icons.edit,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const InputShowcaseScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _buildNavigationButton(
                  context,
                  'Dialogs Showcase',
                  Icons.diamond,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DialogsShowcaseScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => themeProvider.resetTheme(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset to Default'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildColorCard(String title, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '#${color.value.toRadixString(16).substring(2).toUpperCase()}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.edit, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationButton(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _navigateToColorPicker(BuildContext context, String colorType) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ColorPickerScreen(colorType: colorType),
      ),
    );
  }
}
