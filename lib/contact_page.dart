import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6A5AE0), Color(0xFF8F80F7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            "Kontak Saya",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          Text(
            "Email: bagus@example.com",
            style: TextStyle(color: Colors.white),
          ),
          Text(
            "Telepon: +62 812-3456-7890",
            style: TextStyle(color: Colors.white),
          ),
          Text(
            "Instagram: @bagusandryn_",
            style: TextStyle(color: Colors.white),
          ),
          Text("Twitter: @kemanaaaaa", style: TextStyle(color: Colors.white)),
          SizedBox(height: 20),
          Text(
            "Silakan hubungi saya melalui email atau media sosial untuk kerja sama atau pertanyaan.",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
