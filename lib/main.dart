import 'package:flutter/material.dart';
import 'package:pertemuan5/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Buku',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> books = [
      {
        'judul': 'Sebuah Seni Untuk Bersikap Bodo Amat',
        'gambar': 'assets/bukuu1.jpeg',
        'deskripsi': 'Kadang, kunci kedamaian adalah memilih hal mana yang pantas kita pedulikan.'
      },
      {
        'judul': 'Boleh Kalah Asal Jangan Menyerah',
        'gambar': 'assets/bukuu2.jpeg',
        'deskripsi': 'Tidak apa-apa tersandung, yang penting tetap melangkah'
      },
      {
        'judul': 'Untuk Kamu Yang Mau Menyerah',
        'gambar': 'assets/bukuu3.jpeg',
        'deskripsi': 'Ketika langkah terasa berat, buku ini hadir sebagai teman yang memeluk, bukan menghakimi.'
      },
      {
        'judul': 'Berani Berubah Untuk Hidup Yang Lebih Baik',
        'gambar': 'assets/bukuu4.jpeg',
        'deskripsi': 'Untuk hidup yang lebih baik, semuanya dimulai dari diri sendiri'
      },
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 155, 198, 233),
      appBar: AppBar(title: Text('Daftar Buku'), backgroundColor: const Color.fromARGB(255, 71, 156, 212), centerTitle: true),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return ListTile(
            title: Text(book['judul']!),
            trailing: Icon(Icons.arrow_right),
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context)=> DetailPage(
                    judul: book['judul']!,
                    gambar: book['gambar']!,
                    deskripsi: book['deskripsi']!,
                  ),
                )
              );
            },
          );
        },
      ),
    );
  }
}
