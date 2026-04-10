import 'package:flutter/material.dart';
import 'package:jeux_president/president_data.dart';

class ApropoPage extends StatelessWidget {
  const ApropoPage({super.key});

  String genererListePresidents() {
    return listePresidents
        .map((p) => '• ${p.nom} — ${p.pays}')
        .join('\n');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 241, 248, 233),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 27, 94, 32),
        title: const Text(
          'À propos',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color.fromARGB(255, 27, 94, 32),
                    Color.fromARGB(255, 56, 142, 60),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.public, color: Colors.white, size: 52),
                  SizedBox(height: 8),
                  Text(
                    'Présidents Africains',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Le jeu éducatif',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            _section(
              icon: Icons.flag,
              titre: 'Objectif du jeu',
              contenu:
                  'Testez et améliorez vos connaissances sur les présidents africains actuels. '
                  'Une grille de présidents s\'affiche et vous devez trouver celui qui correspond au pays indiqué.',
            ),

            const SizedBox(height: 12),

            _section(
              icon: Icons.sports_esports,
              titre: 'Comment jouer',
              contenu:
                  '1. Un pays africain est affiché en haut de l\'écran.\n'
                  '2. Plusieurs présidents sont présentés dans une grille.\n'
                  '3. Cliquez sur le président qui dirige ce pays.\n'
                  '4. Vous gagnez des points à chaque bonne réponse.\n'
                  '5. Le but est de faire le meilleur score possible avant la fin du temps !',
            ),

            const SizedBox(height: 12),

            _section(
              icon: Icons.people,
              titre: 'Présidents inclus (${listePresidents.length})',
              contenu: genererListePresidents(),
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                'Projet Flutter — UATM Gasa Formation\nGE2/SIL2-RIT2 — 2025/2026',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section({
    required IconData icon,
    required String titre,
    required String contenu,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color.fromARGB(255, 165, 214, 167)),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withValues(alpha: 0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color.fromARGB(255, 27, 94, 32), size: 20),
              const SizedBox(width: 8),
              Text(
                titre,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 27, 94, 32),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            contenu,
            style: const TextStyle(fontSize: 13, height: 1.6),
          ),
        ],
      ),
    );
  }
}