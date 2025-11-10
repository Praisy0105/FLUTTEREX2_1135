import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Ticket Booking',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Movie Ticket Booking', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.deepOrange,
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome to Movie Hub!',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.movie, color: Colors.redAccent),
                        SizedBox(width: 20),
                        Icon(Icons.account_circle, color: Colors.blue),
                      ],
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        foregroundColor: Colors.white,
                      ),
                      child: Text('Book Now'),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Search Section
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for movies...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Featured Movie Section
                Center(
                  child: Column(
                    children: [
                      Image.network(
                        'https://inc42.com/cdn-cgi/image/quality=75/https://asset.inc42.com/2019/04/movie-ticketing.jpg',
                        height: 180,
                      ),
                      SizedBox(height: 10),
                      Text("Featured Movie: The Adventure Begins",
                          style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic)),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                // Movie Categories Header
                Text("Movie Categories",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                SizedBox(height: 10),

                // Categories in multiple rows
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildCategoryTile("Action 🎬",
                              "High-octane thrills", Colors.redAccent),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: _buildCategoryTile("Drama 🎭",
                              "Emotional stories", Colors.deepPurple),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _buildCategoryTile("Comedy 😂",
                              "Laughs and fun", Colors.blueAccent),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: _buildCategoryTile("Horror 👻",
                              "Spooky tales", Colors.black),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _buildCategoryTile("Sci-Fi 🚀",
                              "Future adventures", Colors.teal),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: _buildCategoryTile("Romance ❤️",
                              "Love stories", Colors.pinkAccent),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Movie Category Tile
  Widget _buildCategoryTile(String title, String subtitle, Color color) {
    return Card(
      color: color.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(Icons.local_movies, color: color, size: 30),
        title: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black54),
        onTap: () {
          // TODO: Add navigation or functionality here
        },
      ),
    );
  }
}