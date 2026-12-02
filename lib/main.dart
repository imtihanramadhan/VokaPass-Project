import 'package:flutter/material.dart';

import 'component/app_theme.dart';
import 'routes.dart';

void main() => runApp(const VokaPassApp());

class VokaPassApp extends StatelessWidget {
  const VokaPassApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'VokaPass',
    debugShowCheckedModeBanner: false,
    theme: buildAppTheme(),
    initialRoute: Routes.splash,
    routes: Routes.pages,
  );
}
