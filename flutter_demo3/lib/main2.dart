import 'package:flutter/material.dart';

void main() {
  runApp(const Deneme());
}

class Deneme extends StatelessWidget {
  const Deneme({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("GEZİNCİK"),
          centerTitle: false,
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.notification_add)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.alarm_add)),
            IconButton(
              onPressed: () {},
              icon: Image.asset('assets/exit.png', width: 20),
            ),
          ],
        ),
        body: Column(
          children: [
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Aramak istediğiniz nedir",
                  prefixIcon: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search),
                  ),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Text("Gezincik Demosu"),
                  const Spacer(),
                  Text(
                    "Tümünü gör",
                    style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                  )
                ],
              ),
            ),
            const SizedBox(height: 10.0),

            // İŞTE DEĞİŞEN KISIM BURASI:
            SingleChildScrollView(
              scrollDirection: Axis.horizontal, // Yatayda kaydır
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  _kategoriOgesi("assets/whatsapp.png", "whatsapp"),
                  _kategoriOgesi("assets/instagram.png", "instagram"),
                  _kategoriOgesi("assets/linkedin.png", "linkedin"),
                  _kategoriOgesi("assets/discord.png", "discord"),
                  _kategoriOgesi("assets/telegram.png", "telegram"),
                  _kategoriOgesi("assets/whatsapp.png", "whatsapp"),
                  _kategoriOgesi("assets/instagram.png", "instagram"),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: BottomAppBar(
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notification_important),
          ),
        ),
        drawer: Drawer(
          child: Column(
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.add))
            ],
          ),
        ),
      ),
    );
  }

  // Kodun kalabalık görünmemesi için kategori widget'ını ayırdım
  Widget _kategoriOgesi(String resim, String isim) {
    return Padding(
      padding: const EdgeInsets.only(right: 20.0), // Öğeler arası boşluk
      child: Column(
        children: [
          Image.asset(resim, width: 50, height: 50),
          const SizedBox(height: 5),
          Text(isim),
        ],
      ),
    );
  }
}