import 'package:flutter/material.dart';

class ButtonsShowcaseScreen extends StatelessWidget {
  const ButtonsShowcaseScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons Showcase'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              'Elevated Buttons',
              [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Default Button'),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.check),
                  label: const Text('With Icon'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              'Text Buttons',
              [
                TextButton(
                  onPressed: () {},
                  child: const Text('Text Button'),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Add Item'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              'Outlined Buttons',
              [
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Outlined Button'),
                ),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download),
                  label: const Text('Download'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              'Button Groups',
              [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(onPressed: () {}, child: const Text('Yes')),
                    OutlinedButton(onPressed: () {}, child: const Text('No')),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              'Floating Action Buttons',
              [
                Wrap(
                  spacing: 16,
                  children: [
                    FloatingActionButton(
                      onPressed: () {},
                      child: const Icon(Icons.add),
                    ),
                    FloatingActionButton.extended(
                      onPressed: () {},
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit'),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...children.map((child) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: child,
        )),
      ],
    );
  }
}
