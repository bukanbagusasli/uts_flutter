import 'package:flutter/material.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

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
            "Galeri Saya",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          SizedBox(height: 16),

          GalleryCategory(
            title: "Saya",
            imagePaths: [
              'assets/images/1.jpg',
              'assets/images/2.jpg',
              'assets/images/3.jpg',
              'assets/images/4.jpg',
            ],
          ),
          SizedBox(height: 20),

          GalleryCategory(
            title: "Kucing",
            imagePaths: [
              'assets/images/gua_kcg.jpg',
              'assets/images/kucing_tdr.jpg',
            ],
          ),
          SizedBox(height: 20),

          GalleryCategory(
            title: "W/Kenkawan",
            imagePaths: ['assets/images/w1.jpg', 'assets/images/w2.jpg'],
          ),
          SizedBox(height: 20),

          GalleryCategory(title: "<3", imagePaths: ['assets/images/gua.jpg']),
        ],
      ),
    );
  }
}

class GalleryCategory extends StatelessWidget {
  final String title;
  final List<String> imagePaths;

  const GalleryCategory({
    super.key,
    required this.title,
    required this.imagePaths,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: imagePaths.map((path) {
              return Container(
                margin: const EdgeInsets.only(right: 12),
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage(path),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
