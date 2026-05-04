import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'config.dart';

void main() {
  runApp(const CoastalRadioApp());
}

class CoastalRadioApp extends StatelessWidget {
  const CoastalRadioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coastal Radio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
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
  final player = AudioPlayer();
  bool isPlaying = false;
  bool isLoading = false;

  final String streamUrl = "https://radio.ifastekpanel.com:1645/stream";

  void togglePlay() async {
    if (isPlaying) {
      await player.stop();
      setState(() {
        isPlaying = false;
      });
    } else {
      setState(() {
        isLoading = true;
      });

      try {
        await player.setUrl(streamUrl);
        await player.play();

        setState(() {
          isPlaying = true;
        });
      } catch (e) {
        print("Stream error: $e");
      }

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coastal Radio'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/coastal_logo.png', width: 180),
            const SizedBox(height: 20),
            Text(
              AppConfig.tagline,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              AppConfig.subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
                    onPressed: togglePlay,
                    icon: Icon(isPlaying ? Icons.stop : Icons.play_arrow),
                    label: Text(isPlaying ? 'Stop' : 'Play'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 35,
                        vertical: 15,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
