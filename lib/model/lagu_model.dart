class LaguModel {
  int id;
  String judul;
  String penyanyi;
  String? album;
  String tahunRilis;
  String genre;
  String durasi;
  String foto;
  LaguModel({
    required this.id,
    required this.judul,
    required this.penyanyi,
    this.album,
    required this.tahunRilis,
    required this.genre,
    required this.durasi,
    required this.foto,
  });
}