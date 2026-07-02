import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/custom_drawer.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  void _actionLink(String urlStr) async {
    final url = Uri.parse(urlStr);
    if (await canLaunchUrl(url)) await launchUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      drawer: const CustomDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 75,
                backgroundImage: AssetImage('assets/images/desarrollador.png'),
              ),
              const SizedBox(height: 16),
              const Text('Jesús Alonzo Correa', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const Text('Desarrollador de Software', style: TextStyle(fontSize: 18, color: Colors.blue, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  key: const Key('about_card_padding'),
                  child: Column(
                    children: [
                      _infoRow(Icons.school, 'Universidad', 'Instituto Tecnológico de Las Américas (ITLA)'),
                      _infoRow(Icons.email, 'Correo', 'jcorreac1213@gmail.com'),
                      _infoRow(Icons.phone, 'Teléfono', '+1 (809) 978-5138'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Perfil Profesional',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'Apasionado por la arquitectura limpia y el desarrollo multiplataforma nativo utilizando Flutter y Dart. Comprometido con la creación de interfaces de usuario modernas, fluidas y con altos estándares de calidad UX/UI.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, height: 1.4),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _actionLink('mailto:jcorreac1213@gmail.com'),
                    icon: const Icon(Icons.mail),
                    label: const Text('Correo'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _actionLink('tel:+18099785138'),
                    icon: const Icon(Icons.phone),
                    label: const Text('Llamar'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: () => _actionLink('https://github.com/alonzo2003'),
                icon: const Icon(Icons.code),
                label: const Text('Visitar GitHub'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade200),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue.shade700),
          const SizedBox(width: 12),
          Expanded(child: Text('$label: $value', style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}