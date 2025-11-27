// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'movie_model.dart';

// class MoviePage extends StatefulWidget {
//   const MoviePage({super.key});

//   @override
//   State<MoviePage> createState() => _MoviePageState();
// }

// class _MoviePageState extends State<MoviePage> {
//   // 1️⃣ Ganti dengan API key milikmu
//   final String _apiKey = "a974e60b3dc7ee77bbf020b2f180999d";

//   late Future<List<Movie>> _futureMovies;
//   final _searchController = TextEditingController();
//   String _query = "";

//   @override
//   void initState() {
//     super.initState();
//     // 2️⃣ Ambil data film "Now Playing" saat awal
//     _futureMovies = _fetchNowPlaying();
//   }

//   // 3️⃣ Fungsi untuk ambil data "Now Playing"
//   Future<List<Movie>> _fetchNowPlaying() async {
//     final url = Uri.parse(
//       'https://api.themoviedb.org/3/movie/now_playing?api_key=$_apiKey&language=id-ID&page=1',
//     );

//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final jsonData = jsonDecode(response.body);
//       final List results = jsonData['results'];

//       return results.map((movie) => Movie.fromJson(movie)).toList();
//     } else {
//       throw Exception('Gagal memuat daftar film (${response.statusCode})');
//     }
//   }

//   // 4️⃣ Fungsi untuk pencarian film
//   Future<List<Movie>> _searchMovies(String query) async {
//     final url = Uri.parse(
//       'https://api.themoviedb.org/3/search/movie?api_key=$_apiKey&language=id-ID&query=$query',
//     );

//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final jsonData = jsonDecode(response.body);
//       final List results = jsonData['results'];

//       return results.map((movie) => Movie.fromJson(movie)).toList();
//     } else {
//       throw Exception('Gagal mencari film (${response.statusCode})');
//     }
//   }

//   // 5️⃣ Jalankan pencarian baru
//   void _search() {
//     final query = _searchController.text.trim();
//     if (query.isNotEmpty) {
//       setState(() {
//         _query = query;
//         _futureMovies = _searchMovies(query);
//       });
//       _searchController.clear();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Daftar Film TMDb"),
//         backgroundColor: Colors.indigo,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // 🔍 TextField + Tombol Search (opsional)
//             Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _searchController,
//                     decoration: const InputDecoration(
//                       labelText: "Cari film...",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.search),
//                   onPressed: _search,
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),

//             // 🎞️ FutureBuilder menampilkan daftar film
//             Expanded(
//               child: FutureBuilder<List<Movie>>(
//                 future: _futureMovies,
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator());
//                   } else if (snapshot.hasError) {
//                     return Center(
//                       child: Text(
//                         "Terjadi kesalahan: ${snapshot.error}",
//                         textAlign: TextAlign.center,
//                       ),
//                     );
//                   } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                     return const Center(child: Text("Tidak ada data film."));
//                   }

//                   final movies = snapshot.data!;

//                   return ListView.builder(
//                     itemCount: movies.length,
//                     itemBuilder: (context, index) {
//                       final movie = movies[index];
//                       return _buildMovieCard(movie);
//                     },
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // 6️⃣ Widget untuk menampilkan tiap film
//   Widget _buildMovieCard(Movie movie) {
//     return Card(
//       color: Colors.white,
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       child: ListTile(
//         leading: (movie.posterPath.isNotEmpty)
//             ? Image.network(
//                 movie.fullPosterUrl,
//                 width: 60,
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) {
//                   return const Icon(Icons.broken_image, size: 60);
//                 },
//               )
//             : const Icon(Icons.movie, size: 60),
//         title: Text(
//           movie.title,
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         subtitle: Text(
//           movie.overview,
//           maxLines: 3,
//           overflow: TextOverflow.ellipsis,
//         ),
//       ),
//     );
//   }
// }
