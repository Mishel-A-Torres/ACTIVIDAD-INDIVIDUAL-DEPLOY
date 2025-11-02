import 'package:flutter/material.dart';
import '../api_service.dart';

class ApiDisplay extends StatefulWidget {
  final String flavor;
  final String apiUrl;
  final String apiKey;

  const ApiDisplay({
    super.key,
    required this.flavor,
    required this.apiUrl,
    required this.apiKey,
  });

  @override
  State<ApiDisplay> createState() => _ApiDisplayState();
}

class _ApiDisplayState extends State<ApiDisplay> {
  String result = "Cargando datos...";

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    final api = ApiService(widget.apiUrl);
    final data = await api.fetchData();
    setState(() {
      result = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flavor: ${widget.flavor}'),
        backgroundColor: widget.flavor == 'QA' ? Colors.blueGrey : Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('🔹 Variable de entorno (API_KEY): ${widget.apiKey}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text('🔹 Respuesta de API:\n', style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(result),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _loadData,
                child: const Text("Actualizar"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
