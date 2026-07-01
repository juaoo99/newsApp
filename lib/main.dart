import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart'; // 💡 Certifique-se de importar o hive_flutter aqui
import 'package:newas/presentation/shared/bottom_nav_bar.dart';
import 'package:newas/themes/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:newas/data/services/history_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await HistoryService.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: const BottomNavScreen(),
      theme: Provider.of<ThemeProvider>(context).themeData,
    );
  }
}