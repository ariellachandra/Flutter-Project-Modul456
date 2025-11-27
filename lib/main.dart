// import 'package:flutter/material.dart';
// import 'produk_page.dart'; // Impor halaman produk kita

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Aplikasi Produk',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: ProdukPage(), // Mulai aplikasi di halaman ProdukPage
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'post_page.dart'; // <-- UBAH INI

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Aplikasi API',
//       theme: ThemeData(
//         primarySwatch: Colors.purple, // Ganti tema biar beda
//       ),
//       home: const PostPage(), // <-- UBAH INI
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'weather_page.dart'; // <-- UBAH INI

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Aplikasi Cuaca',
//       theme: ThemeData(
//         primarySwatch: Colors.indigo, // Ganti tema lagi
//       ),
//       home: const WeatherPage(), // <-- UBAH INI
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'movie_page.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Aplikasi Daftar Film',
//       theme: ThemeData(primarySwatch: Colors.indigo),
//       home: const MoviePage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'ui/login_page.dart';
import 'ui/registrasi_page.dart';
import 'ui/produk_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toko Kita',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/login', // Rute awal
      routes: {
        '/login': (context) => const LoginPage(),
        '/registrasi': (context) => const RegistrasiPage(),
        '/produk': (context) => const ProdukListPage(),
      },
    );
  }
}
