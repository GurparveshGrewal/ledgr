import 'package:flutter/material.dart';
import 'package:ledgr/src/core/theme/theme_controller.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SwitchListTile(
              title: Text('Dark Mode'),
              value: context.watch<ThemeController>().isDark,
              onChanged: (value) {
                context.read<ThemeController>().toggleTheme(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}
