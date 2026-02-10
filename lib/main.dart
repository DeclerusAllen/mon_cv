import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CVScreen(),
    );
  }
}

class CVScreen extends StatelessWidget {
  const CVScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon CV"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête
              const Text(
                "Allen Declerus",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Développeur logiciel junior",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.blue),
                  const SizedBox(width: 8),
                  const Text("Haïti"),
                ],
              ),
              const SizedBox(height: 32),

              // Section Profil
              _buildSection("Profil"),
              const Text(
                "Professionnel motivé, tourné vers l'innovation et le travail collaboratif.",
              ),
              const SizedBox(height: 32),

              // Section Compétences
              _buildSection("Compétences"),
              _buildSkillItem("Flutter"),
              _buildSkillItem("Java / Spring Boot"),
              _buildSkillItem("Python"),
              _buildSkillItem("C#"),
              _buildSkillItem(".NET / API"),
              _buildSkillItem("MySQL"),
              _buildSkillItem("HTML / CSS"),
              const SizedBox(height: 32),

              // Section Expérience
              _buildSection("Expérience Professionnelle"),
              _buildExperienceItem(
                "Développeur Junior (Stagiaire)",
                "Byte-Forge | 12/2024 – 09/2025",
                "Développement back-end en C# et ASP.NET.",
              ),
              const SizedBox(height: 32),

              // Section Éducation
              _buildSection("Éducation"),
              _buildEducationItem(
                "Science Informatique – ESIH | 11/2022 – Présent",
              ),
              const SizedBox(height: 32),

              // Section Projets
              _buildSection("Projets"),
              _buildProjectItem(
                "Agribot",
                "Détection de maladies des plantes avec l'équipe Crusaders.",
              ),
              const SizedBox(height: 32),

              // Bouton
              ElevatedButton(
                onPressed: () => print("Contact envoyé"),
                child: const Text("Contacter"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget réutilisable pour les titres de section
  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }

  // Widget réutilisable pour les compétences
  Widget _buildSkillItem(String skill) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green),
          const SizedBox(width: 12),
          Text(skill),
        ],
      ),
    );
  }

  // Widget réutilisable pour l'expérience
  Widget _buildExperienceItem(String title, String details, String description) {
    return Row(
      children: [
        const Icon(Icons.work, color: Colors.blue),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(details, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Text(description),
            ],
          ),
        ),
      ],
    );
  }

  // Widget réutilisable pour l'éducation
  Widget _buildEducationItem(String text) {
    return Row(
      children: [
        const Icon(Icons.school, color: Colors.orange),
        const SizedBox(width: 12),
        Expanded(child: Text(text)),
      ],
    );
  }

  // Widget réutilisable pour les projets
  Widget _buildProjectItem(String title, String description) {
    return Row(
      children: [
        const Icon(Icons.lightbulb, color: Colors.amber),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(description),
            ],
          ),
        ),
      ],
    );
  }
}
