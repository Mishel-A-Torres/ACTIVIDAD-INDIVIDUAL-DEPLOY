import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'widgets/api_display.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env.qa");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final String flavor = "QA";
  final String apiUrl = "https://dog.ceo/api/breeds/image/random"; // 🐶 API pública gratuita

  @override
  Widget build(BuildContext context) {
    final apiKey = dotenv.env['API_KEY'] ?? 'Sin clave';

    return MaterialApp(
      title: 'App QA',
      debugShowCheckedModeBanner: false,
      home: ApiDisplay(flavor: flavor, apiUrl: apiUrl, apiKey: apiKey),
    );
  }
}
