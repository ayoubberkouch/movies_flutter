import 'package:flutter/material.dart';

void main() {
  runApp(const MoviesApp());
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movies App',
      theme: ThemeData.dark(),
      home: const MoviesPage(),
    );
  }
}

class Movie {
  final String title;
  final String image;
  final String description;

  const Movie({
    required this.title,
    required this.image,
    required this.description,
  });
}

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  final List<Movie> movies = const [
    Movie(
      title: 'The Gorge',
      image: 'lib/assets/images/the_gorge.jpg',
      description:
      'Deux agents entraînés se rapprochent malgré la distance qui les sépare.',
    ),
    Movie(
      title: 'Vol à haut risque',
      image: 'lib/assets/images/flight_risk.jpg',
      description:
      'Un pilote transporte un dangereux criminel à bord de son avion.',
    ),
    Movie(
      title: 'Sonic 3, le film',
      image: 'lib/assets/images/sonic3.jpg',
      description:
      'Sonic et ses amis affrontent un nouvel ennemi mystérieux.',
    ),
    Movie(
      title: 'Mufasa : Le Roi Lion',
      image: 'lib/assets/images/mufasa.jpg',
      description:
      'Découvrez l’histoire de Mufasa et ses origines.',
    ),
    Movie(
      title: 'Vaiana 2',
      image: 'lib/assets/images/vaiana2.jpg',
      description:
      'Vaiana part pour une nouvelle aventure à travers les océans.',
    ),
    Movie(
      title: 'Anora',
      image: 'lib/assets/images/anora.jpg',
      description:
      'Une jeune femme voit sa vie changer après une rencontre.',
    ),
  ];

  Movie? selectedMovie;

  @override
  void initState() {
    super.initState();
    selectedMovie = movies[0];
  }

  Widget movieCard(Movie movie) {
    return Card(
      color: Colors.grey[900],
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            movie.image,
            width: double.infinity,
            height: 230,
            fit: BoxFit.contain,
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              movie.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              movie.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Movies App'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Partie 1'),
              Tab(text: 'Partie 2'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: DropdownButton<Movie>(
                      value: selectedMovie,
                      isExpanded: true,
                      items: movies.map((movie) {
                        return DropdownMenuItem<Movie>(
                          value: movie,
                          child: Text(movie.title),
                        );
                      }).toList(),
                      onChanged: (movie) {
                        setState(() {
                          selectedMovie = movie;
                        });
                      },
                    ),
                  ),
                  if (selectedMovie != null)
                    Center(
                      child: SizedBox(
                        width: 250,
                        child: movieCard(selectedMovie!),
                      ),
                    ),
                ],
              ),
            ),
            Center(
              child: SizedBox(
                width: 300,
                child: GridView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: movies.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 150,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    Movie movie = movies[index];

                    return Card(
                      color: Colors.grey[900],
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.asset(
                              movie.image,
                              fit: BoxFit.contain,
                            ),
                          ),
                          Text(
                            movie.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 10),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
