import 'package:flutter/material.dart';

void main() {
  runApp(const AlthafAIApp());
}

class AlthafAIApp extends StatelessWidget {
  const AlthafAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AlthafAI',
      theme: ThemeData(
        primaryColor: const Color(0xFFE31E24),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController promptController = TextEditingController();

  void generateVideo() {
    showDialog(
      context: context,
      builder: (_) => const AlertDialog(
        title: Text("Render Diproses"),
        content: Text("Video AI sedang dibuat di server Indonesia..."),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFE31E24),
        title: const Text("AlthafAI - AI Video Indonesia"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Generate Video AI Super Realistis",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: promptController,
              maxLines: 4,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Masukkan Prompt Video",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE31E24),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: generateVideo,
              child: const Text("Generate Video"),
            ),
          ],
        ),
      ),
    );
  }
}
