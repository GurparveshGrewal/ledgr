import 'package:material_ui/material_ui.dart';
import 'package:ledgr/src/core/theme/theme_controller.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: context
                  .watch<ThemeController>()
                  .isDark, // wtahc still rebuilds or listne to all changes emit/announced.
              onChanged: (value) {
                context.read<ThemeController>().setDarkMode(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}
