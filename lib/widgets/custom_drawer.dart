import 'package:flutter/material.dart';
import '../screens/home_screen.dart' ;
import '../screens/gender_screen.dart';
import '../screens/age_screen.dart';
import '../screens/university_screen.dart';
import '../screens/weather_screen.dart';
import '../screens/pokemon_screen.dart';
import '../screens/wordpress_screen.dart';
import '../screens/about_screen.dart';


class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.construction, color: Colors.white, size: 48),
                SizedBox(height: 10),
                Text('ToolBox Menu', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _drawerItem(context, Icons.home, 'Inicio', const HomeScreen()),
          _drawerItem(context, Icons.face, 'Predicción de Género', const GenderScreen()),
          _drawerItem(context, Icons.cake, 'Predicción de Edad', const AgeScreen()),
          _drawerItem(context, Icons.school, 'Universidades', const UniversityScreen()),
          _drawerItem(context, Icons.cloud, 'Clima RD', const WeatherScreen()),
          _drawerItem(context, Icons.catching_pokemon, 'Pokémon', const PokemonScreen()),
          _drawerItem(context, Icons.newspaper, 'Noticias WP', const WordPressScreen()),
          const Divider(),
          _drawerItem(context, Icons.info, 'Acerca de', const AboutScreen()),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context, IconData icon, String title, Widget targetScreen) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.of(context).pop();
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => targetScreen,
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      },
    );
  }
}