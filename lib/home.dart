import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart'; 
import 'package:jeux_president/president_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late President presidentCible;
  late List<President> options;
  
  final AudioPlayer bgPlayer = AudioPlayer(); 
  final AudioPlayer effectPlayer = AudioPlayer(); 

  int tempsGlobal = 60;
  int score = 0; 
  int meilleurScore = 0; 
  Timer? monTimer;
  bool jeuFini = false;

  @override
  void initState() {
    super.initState();
    jouerMusiqueDeFond();
    genererNouvelleQuestion();
    lancerChronoGlobal();
  }

  void jouerMusiqueDeFond() async {
    await bgPlayer.setReleaseMode(ReleaseMode.loop);
    await bgPlayer.setPlayerMode(PlayerMode.mediaPlayer); 
    await bgPlayer.play(AssetSource('sounds/background_music.mp3'));
  }

  void genererNouvelleQuestion() {
    setState(() {
      presidentCible = listePresidents[Random().nextInt(listePresidents.length)];
      List<President> fauxChoix = listePresidents
          .where((p) => p.nom != presidentCible.nom)
          .toList()
        ..shuffle();
      
      options = [presidentCible, ...fauxChoix.take(8)].toList()..shuffle();
    });
  }

  void lancerChronoGlobal() {
    monTimer?.cancel();
    monTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        if (tempsGlobal > 0) {
          setState(() => tempsGlobal--);
        } else {
          timer.cancel();
          bgPlayer.stop();
          setState(() => jeuFini = true);
          afficherResultats();
        }
      }
    });
  }

  void afficherResultats() {
    if (score > meilleurScore) meilleurScore = score;
    showDialog(
      context: context,
      barrierDismissible: false, 
      builder: (context) => AlertDialog(
        title: const Text("Temps écoulé !"),
        content: Text("Score actuel : $score\nMeilleur score : $meilleurScore"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              recommencerJeu();
            },
            child: const Text("Rejouer"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); 
            },
            child: const Text("Menu"),
          ),
        ],
      ),
    );
  }

  void recommencerJeu() {
    setState(() {
      score = 0;
      tempsGlobal = 60;
      jeuFini = false;
    });
    jouerMusiqueDeFond(); 
    genererNouvelleQuestion();
    lancerChronoGlobal();
  }

  void verifierReponse(President presidentChoisi) async {
    if (jeuFini) return; 

    if (presidentChoisi.nom == presidentCible.nom) {
      await effectPlayer.stop(); // On stoppe l'effet précédent
      await effectPlayer.play(AssetSource('sounds/success.mp3'));
      
      setState(() => score += 5);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Correct ! +5 points"), 
          backgroundColor: Colors.green,
          duration: Duration(milliseconds: 500),
        ),
      );
    } else {
      HapticFeedback.vibrate(); 
      setState(() => score = (score >= 2) ? score - 2 : 0);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Faux (-2). C'était ${presidentCible.nom}"), 
          backgroundColor: Colors.red,
          duration: Duration(milliseconds: 800),
        ),
      );
    }
    genererNouvelleQuestion();
  }

  @override
  void dispose() {
    monTimer?.cancel();
    bgPlayer.dispose();
    effectPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quiz Présidents Africains"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Center(
              child: Text("Score: $score", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: tempsGlobal / 60,
            backgroundColor: Colors.grey[300],
            color: tempsGlobal < 10 ? Colors.red : Colors.green,
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(fontSize: 18, color: Colors.black87),
                children: [
                  const TextSpan(text: "Choisir la photo du président du "),
                  TextSpan(
                    text: "${presidentCible.pays} : ",
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple),
                  ),
                  TextSpan(
                    text: "\n${presidentCible.nom}",
                    style: const TextStyle(
                      fontSize: 24, 
                      fontWeight: FontWeight.w900, 
                      color: Colors.blueAccent
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: GridView.count(
                crossAxisCount: 3, 
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                children: options.map((presi) {
                  return GestureDetector(
                    onTap: () => verifierReponse(presi),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.deepPurple.withOpacity(0.3), width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          presi.imagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Center(child: Icon(Icons.person, size: 30)),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}