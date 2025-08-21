import 'dart:io';

import 'package:app_1/main.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class PageError extends StatefulWidget {
  const PageError({super.key});

  @override
  State<PageError> createState() => _PageErrorState();
}

class _PageErrorState extends State<PageError> {
  Future<void> checkInternetConnection() async {
    final result = await InternetAddress.lookup('google.com').catchError((e) {
      return <InternetAddress>[];
    });

    if (!mounted) return; // Cegah navigasi jika widget sudah di-dispose

    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => const Home()),
      // );
      Navigator.pushReplacement(
        context,
        PageTransition(
          type: PageTransitionType.rightToLeft,
          child: const MyApp(),
          duration: const Duration(milliseconds: 500),
          reverseDuration: const Duration(milliseconds: 500),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak ada koneksi internet')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.wifi_off, size: 100, color: Colors.grey),
                const SizedBox(height: 20),
                const Text(
                  'Tidak ada koneksi internet',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Silakan hidupkan paket data atau Wi-Fi Anda.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () async {
                    await checkInternetConnection();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Coba Lagi'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
