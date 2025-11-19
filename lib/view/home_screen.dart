import 'package:flutter/material.dart';
import 'package:playlistlagu/controller/lagu_controller.dart';
import 'package:playlistlagu/widget/add.dart';
import 'package:playlistlagu/model/lagu_model.dart';
import 'package:playlistlagu/widget/edit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final fromkey = GlobalKey<FormState>();
  LaguController lagu = LaguController();
  TextEditingController foto = TextEditingController();
  TextEditingController judul = TextEditingController();
  TextEditingController penyanyi = TextEditingController();
  TextEditingController album = TextEditingController();
  TextEditingController tahunRilis = TextEditingController();
  TextEditingController genre = TextEditingController();
  TextEditingController durasi = TextEditingController();
  TextEditingController urlLagu = TextEditingController();

  // Added for search
  TextEditingController searchController = TextEditingController();
  List? song;
  List filteredSong = [];

  List buttonChoice = ['Edit', 'Hapus'];
  int? laguId;

  getLagu() {
    setState(() {
      song = lagu.laguList;
      filteredSong = song != null ? List.from(song!) : [];
    });
  }

  void _filterSong(String query) {
    final q = query.toLowerCase();
    setState(() {
      if (q.isEmpty) {
        filteredSong = song != null ? List.from(song!) : [];
      } else {
        filteredSong = (song ?? []).where((s) {
          final jud = (s.judul ?? '').toString().toLowerCase();
          final peny = (s.penyanyi ?? '').toString().toLowerCase();
          return jud.contains(q) || peny.contains(q);
        }).toList();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    getLagu();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          'Playlist Lagu Hatkor',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                laguId = null;
              });
              judul.text = '';
              penyanyi.text = '';
              album.text = '';
              tahunRilis.text = '';
              genre.text = '';
              Addlagu().showFullModal(context, addItem(null));
            },
            icon: Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://i.pinimg.com/736x/e2/04/93/e20493cf81fe831e035ab6e813f1a692.jpg',
            ),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.6),
              BlendMode.darken,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
          child: Column(
            children: [
              TextField(
                controller: searchController,
                onChanged: _filterSong,
                style: TextStyle(color: Colors.white, fontFamily: 'Poppins'),
                decoration: InputDecoration(
                  hintText: 'Cari judul atau penyanyi...',
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: Colors.white),
                  filled: true,
                  fillColor: Colors.black54,
                  contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              SizedBox(height: 12),

              
              Container(
                height: 90,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage('https://radiostar.harianjogja.com/assets/2017/04/jeruji-bandung.jpg'),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.35), BlendMode.darken),
                  ),
                ),
                child: Center(
                  child: Text(
                    'Welcome to playlist lagu hatkor',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 12),

              
              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.60,
                  ),
                  itemCount: filteredSong.length,
                  itemBuilder: (context, index) {
                    final item = filteredSong[index];
                    // find original index in song list to support edit/delete
                    final originalIndex = (song ?? []).indexWhere((s) => s.id == item.id);
                    return Card(
                      color: Colors.grey[900],
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(item.foto),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(4),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.judul,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Container(
                                        height: 25,
                                        width: 25,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(50),
                                          color: const Color.fromARGB(255, 80, 201, 84),
                                        ),
                                        child: Icon(
                                          Icons.play_arrow,
                                          color: Colors.white,
                                          size: 17,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    '${item.penyanyi} - ${item.album}',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                      fontFamily: 'Poppins',
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    '0 - ${item.durasi}',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                      fontFamily: 'Poppins',
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Genre : ${item.genre}',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                      fontFamily: 'Poppins',
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: PopupMenuButton(
                              icon: Icon(Icons.more_vert, color: Colors.white),
                              onSelected: (value) {
                                if (value == 'Edit') {
                                  if (originalIndex != -1) {
                                    setState(() {
                                      laguId = song![originalIndex].id;
                                    });

                                    judul.text = song![originalIndex].judul;
                                    penyanyi.text = song![originalIndex].penyanyi;
                                    album.text = song![originalIndex].album;
                                    genre.text = song![originalIndex].genre;
                                    foto.text = song![originalIndex].foto;
                                    durasi.text = song![originalIndex].durasi;
                                    Editlagu().showFullModal(context, addItem(originalIndex));
                                  }
                                } else if (value == 'Hapus') {
                                  if (originalIndex != -1) {
                                    setState(() {
                                      lagu.laguList.removeAt(originalIndex);
                                      getLagu();
                                    });
                                  }
                                }
                              },
                              itemBuilder: (context) => buttonChoice
                                  .map(
                                    (choice) => PopupMenuItem<String>(
                                      value: choice,
                                      child: Text(choice),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget addItem(int? index) {
    return Container(
      child: Form(
        key: fromkey,
        child: Column(
          children: [
            TextFormField(
              controller: judul,
              decoration: InputDecoration(
                labelText: 'Judul Lagu',
                labelStyle: TextStyle(color: Colors.grey, fontFamily: 'Poppins',),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    15.0,
                  ), // Added border radius
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Judul Lagu tidak boleh kosong';
                }
                return null;
              },
            ),
            SizedBox(height: 20),

            TextFormField(
              controller: penyanyi,
              decoration: InputDecoration(
                labelText: 'Penyanyi',
                labelStyle: TextStyle(color: Colors.grey, fontFamily: 'Poppins',),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    15.0,
                  ), // Added border radius
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Penyanyi Lagu tidak boleh kosong';
                }
                return null;
              },
            ),

            SizedBox(height: 20),

            TextFormField(
              controller: album,
              decoration: InputDecoration(
                labelText: 'Album',
                labelStyle: TextStyle(color: Colors.grey, fontFamily: 'Poppins',),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    15.0,
                  ), // Added border radius
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Album Lagu tidak boleh kosong';
                }
                return null;
              },
            ),

            SizedBox(height: 20),

            TextFormField(
              controller: genre,
              decoration: InputDecoration(
                labelText: 'Genre',
                labelStyle: TextStyle(color: Colors.grey, fontFamily: 'Poppins',),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    15.0,
                  ), // Added border radius
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Genre Lagu tidak boleh kosong';
                }
                return null;
              },
            ),

            SizedBox(height: 20),

            TextFormField(
              controller: foto,
              decoration: InputDecoration(
                labelText: 'Foto',
                labelStyle: TextStyle(color: Colors.grey, fontFamily: 'Poppins',),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    15.0,
                  ), // Added border radius
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Foto Lagu tidak boleh kosong';
                }
                return null;
              },
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                if (fromkey.currentState!.validate()) {
                  if (index != null) {
                    setState(() {
                      song![index] = LaguModel(
                        id: laguId!,
                        judul: judul.text,      // Use .text to get the value
                        penyanyi: penyanyi.text,
                        album: album.text,
                        tahunRilis: tahunRilis.text,
                        genre: genre.text,
                        durasi: durasi.text,
                        foto: foto.text,
                      );
                    });
                    getLagu();
                    Navigator.pop(context);
                  } else {
                    int _id_lagu = song!.length + 1;
                    song!.add(
                      LaguModel(
                        id: _id_lagu,
                        judul: judul.text,
                        penyanyi: penyanyi.text,
                        album: album.text,
                        tahunRilis: '2023',
                        genre: genre.text,
                        durasi: '3:00',
                        foto: foto.text,
                      ),
                    );
                    getLagu();
                    Navigator.pop(context);
                  }
                }
              },
              child: Text(
                'Simpan',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
