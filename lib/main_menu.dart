import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'home.dart';
import 'a_propos.dart';
import 'contact.dart';

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: const Color.fromARGB(255, 200, 178, 178),
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          const Expanded(
            child: Center(
              child: Text(
                'Bienvenue sur\nCulture Genius', 
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueAccent),
              ),
            ),
          ),
          
          Expanded(
            child: Row(
              children: [
                _buildInkWellCard(
                  context, 
                  'Jeu', 
                  Icons.play_arrow, 
                  Colors.blue, 
                  () => Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage())),
                ),
                _buildInkWellCard(
                  context, 
                  'À propos', 
                  Icons.info, 
                  Colors.yellow, 
                  () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ApropoPage())),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Row(
              children: [
                _buildInkWellCard(
                  context, 
                  'Contact', 
                  Icons.support_agent, 
                  Colors.green, 
                  // 2. AJOUT de la navigation réelle
                  () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactPage())),
                ),
                _buildInkWellCard(
                  context, 
                  'Quitter', 
                  Icons.close, 
                  Colors.red, 
                  // 3. AJOUT de la fermeture de l'application
                  () => SystemNavigator.pop(), 
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInkWellCard(BuildContext context, String titre, IconData icone, Color couleur, VoidCallback action) {
    return Expanded(
      child: Material(
        color: couleur.withValues(alpha: 0.4), 
        child: InkWell(
          onTap: action, 
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icone, size: 30),
              const SizedBox(height: 8),
              Text(titre, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}