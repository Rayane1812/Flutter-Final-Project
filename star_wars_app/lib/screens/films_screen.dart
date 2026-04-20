import 'package:flutter/material.dart';
import '../services/swapi_service.dart';

class FilmsScreen extends StatefulWidget {
  @override
  _FilmsScreenState createState() => _FilmsScreenState();
}

class _FilmsScreenState extends State<FilmsScreen> {
  List<Map<String, dynamic>> films = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadFilms();
  }

  void loadFilms() async {
    try {
      final result = await SwapiService.fetchFilms();
      setState(() {
        films = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFFFFE81F)),
            SizedBox(height: 16),
            Text('Chargement des films...', style: TextStyle(color: Colors.white54)),
          ],
        ),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error, color: Colors.red, size: 48),
            SizedBox(height: 12),
            Text(errorMessage, style: TextStyle(color: Colors.white70)),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isLoading = true;
                  errorMessage = '';
                });
                loadFilms();
              },
              child: Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: films.length,
      itemBuilder: (context, index) {
        var film = films[index];
        return Card(
          color: Color(0xFF1A1A2E),
          margin: EdgeInsets.only(bottom: 16),
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: Color(0xFFFFE81F),
              child: Text(
                'EP${film['episode_id']}',
                style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
            title: Text(
              film['title'] ?? 'Inconnu',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Sortie : ${film['release_date'] ?? 'inconnue'}',
              style: TextStyle(color: Colors.white54),
            ),
            iconColor: Color(0xFFFFE81F),
            collapsedIconColor: Colors.white54,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(color: Colors.white24),
                    Row(
                      children: [
                        Text('Réalisateur : ', style: TextStyle(color: Color(0xFFFFE81F))),
                        Text(film['director'] ?? 'inconnu', style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Text('Producteur : ', style: TextStyle(color: Color(0xFFFFE81F))),
                        Expanded(
                          child: Text(film['producer'] ?? 'inconnu', style: TextStyle(color: Colors.white70)),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text('Opening Crawl :', style: TextStyle(color: Color(0xFFFFE81F))),
                    SizedBox(height: 6),
                    Text(
                      (film['opening_crawl'] ?? '').replaceAll('\r\n', ' '),
                      style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic, height: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}