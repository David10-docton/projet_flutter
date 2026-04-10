import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; 

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  Future<void> _envoyerEmail() async {
    final String nom = _nomController.text;
    final String prenom = _prenomController.text;
    final String message = _messageController.text;
    final String monEmail = "deogracias.hinvi10@gmail.com";

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: monEmail,
      queryParameters: {
        'subject': 'Contact de $prenom $nom (Culture Genius)',
        'body': message,
      },
    );

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri, mode: LaunchMode.externalApplication);
      } else {
        throw 'Impossible de lancer $emailUri';
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur : ${e.toString()}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contactez-moi"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Icon(Icons.email_outlined, size: 60, color: Colors.green),
            const SizedBox(height: 20),
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: "Nom", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _prenomController,
              decoration: const InputDecoration(labelText: "Prénom", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _messageController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Votre message",
                hintText: "Pourquoi voulez-vous me contacter ?",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _envoyerEmail,
                icon: const Icon(Icons.send),
                label: const Text("Envoyer le message"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, 
                  foregroundColor: Colors.white
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}