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
                    icon: const Icon(Icons.search), // asset yerine ikon eklendi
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
                  Spacer(),
                  Text(
                    "Tümünü gör",
                    style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                  )
                ],
              ),
            ),
            const SizedBox(height: 10.0),
            
            // ÇÖZÜM: ListView'u bir SizedBox ile sarmalayarak yükseklik verdik
            SizedBox(
              height: 100, // Listenin kaplayacağı toplam yükseklik
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: [
                  // Her bir öğeyi _kategoriOgesi fonksiyonu ile oluşturuyoruz (Kod tekrarını önlemek için)
                  _categoryElement("assets/whatsapp.png", "WhatsApp"),
                  _categoryElement("assets/instagram.png", "Instagram"),
                  _categoryElement("assets/linkedin.png", "Linkedin"),
                  _categoryElement("assets/discord.png", "Discord"),
                  _categoryElement("assets/telegram.png", "Telegram"),
                  _categoryElement("assets/whatsapp.png", "WhatsApp"),
                  _categoryElement("assets/instagram.png", "Instagram"),
                  _categoryElement("assets/linkedin.png", "Linkedin"),
                  _categoryElement("assets/discord.png", "Discord"),
                  _categoryElement("assets/telegram.png", "Telegram"),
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

  // Kodun daha temiz görünmesi için yardımcı fonksiyon
  Widget _categoryElement(String imagePath, String iconName) {
    return SizedBox(
      width: 80, // Her bir öğenin genişliği
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, width: 40, height: 40),
          const SizedBox(height: 8),
          Text(iconName, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}