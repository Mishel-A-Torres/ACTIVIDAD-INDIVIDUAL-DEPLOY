import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'widgets/api_display.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env.prod");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final String flavor = "PROD";
  final String apiUrl = "https://catfact.ninja/fact"; // 🐱 API pública gratuita

  @override
  Widget build(BuildContext context) {
    final apiKey = dotenv.env['API_KEY'] ?? 'Sin clave';

    return MaterialApp(
      title: 'App PROD',
      debugShowCheckedModeBanner: false,
      home: ApiDisplay(flavor: flavor, apiUrl: apiUrl, apiKey: apiKey),
    );
  }
}
