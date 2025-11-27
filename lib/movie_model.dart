// class Movie {
//   final String title;
//   final String overview;
//   final String posterPath;

//   Movie({
//     required this.title,
//     required this.overview,
//     required this.posterPath,
//   });

//   // URL lengkap poster TMDb (gabungkan dengan URL dasar)
//   String get fullPosterUrl => "https://image.tmdb.org/t/p/w500$posterPath";

//   // Factory untuk parsing JSON dari TMDb
//   factory Movie.fromJson(Map<String, dynamic> json) {
//     return Movie(
//       title: json['title'] ?? "Tidak ada judul",
//       overview: json['overview'] ?? "Tidak ada deskripsi",
//       posterPath: json['poster_path'] ?? "", // bisa kosong
//     );
//   }
// }
