import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Halaman Home",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(139, 255, 255, 255),
                ),
              ),
              const SizedBox(height: 40),
              Image.asset(
                "assets/kucing.jpeg", // gambar kucing
                height: 180,
              ),
              const SizedBox(height: 20),
              const Text(
                "Ini adalah seekor kucing. Kucing termasuk hewan peliharaan populer karena lucu dan jinak.\n\n"
                "Ayo jelajahi halaman berikutnya untuk melihat hewan lain!",
                style: TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 255, 153),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/tujuan');
                },
                icon: const Icon(Icons.pets),
                label: const Text(
                  "Lihat hewan lain",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
