import 'package:flutter/material.dart';
import '../services/swapi_service.dart';

class CharactersScreen extends StatefulWidget {
  @override
  _CharactersScreenState createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  List<Map<String, dynamic>> characters = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadCharacters();
  }

  void loadCharacters() async {
    try {
      final result = await SwapiService.fetchCharacters();
      setState(() {
        characters = result;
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
            Text('Chargement des personnages...', style: TextStyle(color: Colors.white54)),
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
                loadCharacters();
              },
              child: Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: characters.length,
      itemBuilder: (context, index) {
        var character = characters[index];
        String name = character['name'] ?? 'Inconnu';

        return Card(
          color: Color(0xFF1A1A2E),
          margin: EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Color(0xFFFFE81F),
                      child: Text(
                        _getInitials(name),
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Text(
                      name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Divider(color: Colors.white24, height: 24),
                _buildInfo('Genre', _translateGender(character['gender'])),
                _buildInfo('Année de naissance', character['birth_year']),
                _buildInfo('Taille', character['height'], suffix: 'cm'),
                _buildInfo('Masse', character['mass'], suffix: 'kg'),
                _buildInfo('Couleur des yeux', character['eye_color']),
                _buildInfo('Couleur des cheveux', character['hair_color']),
                _buildInfo('Couleur de peau', character['skin_color']),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getInitials(String name) {
    List<String> parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  String _translateGender(dynamic gender) {
    if (gender == null) return 'inconnu';
    switch (gender.toString().toLowerCase()) {
      case 'male':
        return 'Homme';
      case 'female':
        return 'Femme';
      case 'n/a':
      case 'none':
        return 'N/A';
      default:
        return gender.toString();
    }
  }

  Widget _buildInfo(String label, dynamic value, {String suffix = ''}) {
    String display = (value == null || value == 'unknown' || value == 'n/a')
        ? 'inconnu'
        : '${value.toString()}${suffix.isNotEmpty ? ' $suffix' : ''}';
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 180,
            child: Text(
              '$label :',
              style: TextStyle(color: Color(0xFFFFE81F), fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ),
          Expanded(
            child: Text(
              display,
              style: TextStyle(color: Colors.white70, fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}