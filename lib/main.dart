


import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// 🎬 Model class for a movie item
class MovieItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const MovieItem(this.title, this.description, this.icon, this.color);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Ticket Booking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: const MovieBookingScreen(),
    );
  }
}

class MovieBookingScreen extends StatefulWidget {
  const MovieBookingScreen({super.key});

  @override
  State<MovieBookingScreen> createState() => _MovieBookingScreenState();
}

class _MovieBookingScreenState extends State<MovieBookingScreen> {
  final List<MovieItem> movies = [
    const MovieItem("Avengers", "Action-packed superhero film", Icons.local_movies, Colors.deepOrange),
    const MovieItem("Inception", "Mind-bending thriller", Icons.movie_filter, Colors.deepOrangeAccent),
    const MovieItem("Interstellar", "Space exploration drama", Icons.travel_explore, Colors.orange),
    const MovieItem("Titanic", "Romantic disaster epic", Icons.favorite, Colors.deepOrange),
    const MovieItem("The Dark Knight", "Dark superhero saga", Icons.night_shelter, Colors.orangeAccent),
    const MovieItem("Joker", "Psychological crime drama", Icons.sentiment_dissatisfied, Colors.deepOrange),
  ];

  List<MovieItem> filteredMovies = [];
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredMovies = List.from(movies);

    searchController.addListener(() {
      filterMovies(searchController.text);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void filterMovies(String query) {
    final search = query.toLowerCase();
    setState(() {
      if (search.isEmpty) {
        filteredMovies = List.from(movies);
      } else {
        filteredMovies = movies.where((movie) => movie.title.toLowerCase().contains(search)).toList();
      }
    });
  }

  void addMovie() {
    final newMovie = MovieItem(
      "New Movie ${movies.length + 1}",
      "A newly added exciting movie!",
      Icons.movie_creation,
      Colors.deepOrange,
    );
    setState(() {
      movies.add(newMovie);
      filteredMovies.add(newMovie);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("New movie added!")),
    );
  }

  void bookTicket(MovieItem movie) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Booking ticket for ${movie.title}...")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Ticket Booking"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ✅ Properly sized image at the top
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://media.istockphoto.com/id/1177049680/vector/movie-tickets-vector-cinema-ticket-design.jpg?s=612x612&w=0&k=20&c=6gZIUIPsNas6jCs-Vh3SeX7kTu6zGFUEVZDLdQHDvCc=',
                  fit: BoxFit.contain, // ensures the image fits properly
                ),
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              "🎬 Book Your Favorite Movie!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search Movies",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredMovies.length,
              itemBuilder: (context, index) {
                final movie = filteredMovies[index];
                return movieCard(movie);
              },
            ),
            const SizedBox(height: 16),
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.deepOrange.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "🎟 Booking Visualization Area",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addMovie,
        backgroundColor: Colors.deepOrange,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget movieCard(MovieItem movie) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: movie.color,
          child: Icon(movie.icon, color: Colors.white),
        ),
        title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(movie.description),
        trailing: ElevatedButton(
          onPressed: () => bookTicket(movie),
          style: ElevatedButton.styleFrom(
            backgroundColor: movie.color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text("Book"),
        ),
      ),
    );
  }
}
