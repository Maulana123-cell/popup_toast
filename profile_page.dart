import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget item(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.blueAccent,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 7),
        Text(
          value,
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w300,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [

            // 🔵 Background + Foto Profile
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1504805572947-34fad45aed93?q=80&w=1470&auto=format&fit=crop'
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                alignment: Alignment(0.0, 2.5),
                child: CircleAvatar(
                  radius: 60.0,
                  backgroundImage: NetworkImage(
                    'https://i.ibb.co.com/hFdZbF79/Whats-App-Image-2026-03-23-at-17-33-12.jpg'
                  ),
                ),
              ),
            ),

            SizedBox(height: 60),

            // 🔵 Nama
            Text(
              "MAULANA RAMADHAN",
              style: TextStyle(
                fontSize: 25,
                color: Colors.blueGrey,
                letterSpacing: 2.0,
                fontWeight: FontWeight.w400,
              ),
            ),

            SizedBox(height: 10),

            // 🔵 Lokasi
            Text(
              "TANGERANG, Indonesia",
              style: TextStyle(
                fontSize: 18,
                color: Colors.black45,
                letterSpacing: 2.0,
                fontWeight: FontWeight.w300,
              ),
            ),

            SizedBox(height: 10),

            // 🔵 Pekerjaan
            Text(
              "Flutter Software Engineer",
              style: TextStyle(
                fontSize: 15,
                color: Colors.black45,
                letterSpacing: 2.0,
                fontWeight: FontWeight.w300,
              ),
            ),

            SizedBox(height: 20),

            // 🔵 Card Statistik
            Card(
              color: Colors.white,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(child: item("Project", "16")),
                    Expanded(child: item("Followers", "2308")),
                    Expanded(child: item("Following", "180")),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}