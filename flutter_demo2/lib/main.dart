import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(debugShowCheckedModeBanner: false, home: const MyHomePage()),
  );
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Merhabalar"),
        centerTitle: false,
        actions: [
          // GÜÇ TUŞU
          IconButton(
            icon: const Icon(Icons.power_settings_new, color: Colors.black87),
            onPressed: () {
              // ScaffoldMessenger alt taraftan siyah bir bar (SnackBar) çıkarır
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Güç tuşuna bastın")),
              );
            },
          ),
          // UÇAK TUŞU
          IconButton(
            icon: const Icon(Icons.flight_takeoff),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Uçak tuşuna bastın")),
              );
            },
          ),
          IconButton(
            icon: Image.asset(
              'assets/bell.png',
              width: 24,
              height: 24,
              color: Colors.black87,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: const Center(child: Text("Buraya bişiler yazdım")),
      drawer: const Drawer(),
    );
  }
}
