import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// Movie Model
class Movie {
  final String title;
  final String poster;
  final String year;
  final String rating;
  final String description;
  final List<String> showTimes;

  Movie({
    required this.title,
    required this.poster,
    required this.year,
    required this.rating,
    required this.description,
    required this.showTimes,
  });
}

// Mock Data
List<Movie> nowShowing = [
  Movie(
    title: "Inception",
    poster: "images/incep.png",
    year: "2010",
    rating: "8.8",
    description: "A mind-bending thriller by Christopher Nolan.",
    showTimes: ["10:00", "13:00", "16:00", "19:00"],
  ),
  Movie(
    title: "Interstellar",
    poster: "images/inter.jpg",
    year: "2014",
    rating: "8.6",
    description: "A journey through space and time.",
    showTimes: ["11:00", "14:00", "17:00", "20:00"],
  ),
];

List<Movie> comingSoon = [
  Movie(
    title: "Avatar 2",
    poster: "assets/avatar2.jpg",
    year: "2025",
    rating: "TBD",
    description: "James Cameron's sequel to Avatar.",
    showTimes: ["Coming Soon"],
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movie Booking UI',
      theme: ThemeData.dark(),
      home: const MovieHomePage(),
    );
  }
}

class MovieHomePage extends StatelessWidget {
  const MovieHomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Movies"),
          bottom: const TabBar(
            tabs: [Tab(text: "Now Showing"), Tab(text: "Coming Soon")],
          ),
        ),
        body: TabBarView(
          children: [
            MovieGrid(movies: nowShowing),
            MovieGrid(movies: comingSoon),
          ],
        ),
      ),
    );
  }
}

class MovieGrid extends StatelessWidget {
  final List<Movie> movies;
  const MovieGrid({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GridView.builder(
        itemCount: movies.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (context, index) {
          final movie = movies[index];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => MovieDetailPage(movie: movie)),
            ),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Hero(
                      tag: movie.title,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.asset(movie.poster, fit: BoxFit.cover),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(movie.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text("${movie.year} • ⭐ ${movie.rating}", style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class MovieDetailPage extends StatefulWidget {
  final Movie movie;
  const MovieDetailPage({super.key, required this.movie});

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  String? selectedTime;
  List<String> selectedSeats = [];

  // แถวที่นั่ง
  final Map<String, List<String>> seatRows = {
    "A": ["A1", "A2", "A3", "A4"],
    "B": ["B1", "B2", "B3", "B4"],
    "C": ["C1", "C2", "C3", "C4"],
    "D": ["D1", "D2", "D3", "D4"],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.movie.title)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: widget.movie.title,
                child: Image.asset(widget.movie.poster, height: 300, fit: BoxFit.cover),
              ),
              const SizedBox(height: 16),
              Text(widget.movie.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text("${widget.movie.year} • ⭐ ${widget.movie.rating}", style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 16),
              Text(widget.movie.description, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 24),

              // Show Times
              const Text("Show Times:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: widget.movie.showTimes.map((time) {
                  final isSelected = selectedTime == time;
                  return ChoiceChip(
                    label: Text(time),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedTime = time;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Seat Selection แบบแถว A-D
              const Text("Select Seats:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Column(
                children: seatRows.entries.map((entry) {
                  final rowLabel = entry.key;
                  final seats = entry.value;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: seats.map((seat) {
                        final isSelected = selectedSeats.contains(seat);
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  selectedSeats.remove(seat);
                                } else {
                                  selectedSeats.add(seat);
                                }
                              });
                            },
                            child: Container(
                              width: 50,
                              height: 50,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.green : Colors.grey[800],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(seat, style: const TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Book Now Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (selectedTime != null && selectedSeats.isNotEmpty)
                      ? () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Booked ${selectedSeats.join(", ")} for $selectedTime!')),
                          );
                          setState(() {
                            selectedSeats.clear();
                            selectedTime = null;
                          });
                        }
                      : null,
                  child: const Text("Book Now"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

