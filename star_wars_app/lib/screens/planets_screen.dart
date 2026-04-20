import 'package:flutter/material.dart';
import '../services/swapi_service.dart';

class PlanetsScreen extends StatefulWidget {
  @override
  _PlanetsScreenState createState() => _PlanetsScreenState();
}

class _PlanetsScreenState extends State<PlanetsScreen> {
  List<Map<String, dynamic>> planets = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadPlanets();
  }

  void loadPlanets() async {
    try {
      final result = await SwapiService.fetchPlanets();
      setState(() {
        planets = result;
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
            Text('Chargement des planètes...', style: TextStyle(color: Colors.white54)),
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
                loadPlanets();
              },
              child: Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: planets.length,
      itemBuilder: (context, index) {
        var planet = planets[index];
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
                    Icon(Icons.public, color: Color(0xFFFFE81F), size: 32),
                    SizedBox(width: 12),
                    Text(
                      planet['name'] ?? 'Inconnue',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Divider(color: Colors.white24, height: 24),
                _buildInfo('Climat', planet['climate']),
                _buildInfo('Terrain', planet['terrain']),
                _buildInfo('Population', planet['population']),
                _buildInfo('Diamètre', planet['diameter']),
                _buildInfo('Gravité', planet['gravity']),
                _buildInfo('Période orbitale', planet['orbital_period']),
                _buildInfo('Période de rotation', planet['rotation_period']),
                _buildInfo('Surface aquatique', planet['surface_water']),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfo(String label, dynamic value) {
    String display = (value == null || value == 'unknown') ? 'inconnu' : value.toString();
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