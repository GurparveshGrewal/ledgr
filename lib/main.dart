import 'package:ledgr/src/app/app.dart';
import 'package:ledgr/src/core/theme/theme_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeController(),
      child: const LedgrApp(),
    ),
  );
}
