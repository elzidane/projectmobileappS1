import 'package:flutter/material.dart';

class Profil extends StatelessWidget {
  const Profil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                'https://i.pinimg.com/736x/e2/04/93/e20493cf81fe831e035ab6e813f1a692.jpg',
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.arrow_back_ios, color: Colors.white),
                        SizedBox(width: 10),
                        Text(
                          'Back',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 70,
                      height: 30,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 124, 124, 124),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.edit, color: Colors.white, size: 17),
                            SizedBox(width: 5),
                            Text(
                              'Edit',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        
                SizedBox(height: 50),
        
                CircleAvatar(
                  radius: 100,
                  backgroundImage: AssetImage('assets/images/profile.jpg'),
                ),
        
                Column(
                  children: [
                    SizedBox(height: 20),
                    Text(
                      'EL Zidane Ardyansyah',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Mobile Developer | Flutter Enthusiast',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
        
                SizedBox(height: 20),
        
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      255,
                                      229,
                                      172,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    Icons.star,
                                    color: const Color.fromARGB(255, 255, 153, 0),
                                    size: 30,
                                  ),
                                ),
        
                                SizedBox(width: 10),
        
                                Text(
                                  'Pro Member',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    color: const Color.fromARGB(255, 0, 13, 70),
                                  ),
                                ),
                              ],
                            ),
        
                            Icon(Icons.arrow_forward_ios_rounded, size: 20),
                          ],
                        ),
        
                        SizedBox(height: 20),
        
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 172, 207, 255),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    Icons.stacked_bar_chart,
                                    color: const Color.fromARGB(255, 0, 119, 255),
                                    size: 30,
                                  ),
                                ),
        
                                SizedBox(width: 10),
        
                                Text(
                                  'Statistik Lagu',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    color: const Color.fromARGB(255, 0, 13, 70),
                                  ),
                                ),
                              ],
                            ),
        
                            Icon(Icons.arrow_forward_ios_rounded, size: 20),
                          ],
                        ),
        
                        SizedBox(height: 20),
        
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 208, 172, 255),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    Icons.music_note_rounded,
                                    color: const Color.fromARGB(255, 140, 0, 255),
                                    size: 30,
                                  ),
                                ),
        
                                SizedBox(width: 10),
        
                                Text(
                                  'Playlist Anda',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    color: const Color.fromARGB(255, 0, 13, 70),
                                  ),
                                ),
                              ],
                            ),
        
                            Icon(Icons.arrow_forward_ios_rounded, size: 20),
                          ],
                        ),
        
                        SizedBox(height: 20),
        
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 255, 172, 172),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    Icons.logout,
                                    color: const Color.fromARGB(255, 255, 0, 0),
                                    size: 30,
                                  ),
                                ),
        
                                SizedBox(width: 10),
        
                                Text(
                                  'Logout',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    color: const Color.fromARGB(255, 0, 13, 70),
                                  ),
                                ),
                              ],
                            ),
        
                            Icon(Icons.arrow_forward_ios_rounded, size: 20),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
