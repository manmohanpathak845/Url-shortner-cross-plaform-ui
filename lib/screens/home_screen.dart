import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _urlController = TextEditingController();

  final AppService _apiService = AppService();

  String shortUrl = "";
  bool isLoading = false;

  Future<void> shortenUrl() async {
    if (_urlController.text.isEmpty) return;

    setState(() {
      isLoading = true;
    });

    final result = await _apiService.shortenUrl(_urlController.text);

    setState(() {
      shortUrl = result ?? "Failed to shorten URL";
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("URL Shortener"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _urlController,
              decoration: const InputDecoration(
                labelText: "Enter URL",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: shortenUrl,
                child: const Text("Shorten URL"),
              ),
            ),
            const SizedBox(height: 30),
            if (isLoading)
              const CircularProgressIndicator(),
            if (shortUrl.isNotEmpty)
              SelectableText(
                shortUrl,
                style: const TextStyle(
                  color: Colors.blue,
                  fontSize: 18,
                ),
              ),
          ],
        ),
      ),
    );
  }
}