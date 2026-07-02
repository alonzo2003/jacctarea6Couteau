import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:audioplayers/audioplayers.dart';
import '../providers/app_providers.dart';
import '../models/pokemon_model.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/error_card.dart';

class PokemonScreen extends ConsumerStatefulWidget {
  const PokemonScreen({super.key});
  @override
  ConsumerState<PokemonScreen> createState() => _PokemonScreenState();
}


class _PokemonScreenState extends ConsumerState<PokemonScreen> {
  final _controller = TextEditingController(text: 'pikachu');
  final AudioPlayer _audioPlayer = AudioPlayer();
  PokemonModel? _pokemon;
  bool _loading = false;
  String? _error;

  void _search() async {
    if (_controller.text.isEmpty) return;
    setState(() { _loading = true; _error = null; _pokemon = null; });
    try {
      final data = await ref.read(apiServiceProvider).getPokemon(_controller.text);
      setState(() { _pokemon = data; });
      _playCry(data.cryUrl);
    } catch (e) {
      setState(() { _error = e.toString(); });
    } finally {
      setState(() { _loading = false; });
    }
  }

  void _playCry(String url) async {
    if (url.isNotEmpty) {
      try {
        await _audioPlayer.stop();
        await _audioPlayer.play(UrlSource(url));
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscador Pokémon')),
      drawer: const CustomDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Nombre del Pokémon',
                suffixIcon: IconButton(icon: const Icon(Icons.search), onPressed: _search),
              ),
              onSubmitted: (_) => _search(),
            ),
            const SizedBox(height: 20),
            if (_loading) const SpinKitChasingDots(color: Colors.amber, size: 50.0),
            if (_error != null) ErrorCard(message: _error!),
            if (_pokemon != null) ...[
              Card(
                child: Column(
                  children: [
                    Image.network(_pokemon!.imageUrl, height: 200, width: 200),
                    Text(_pokemon!.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.volume_up, size: 36, color: Colors.blue),
                      onPressed: () => _playCry(_pokemon!.cryUrl),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      key: const Key('pokemon_details_padding'),
                      child: Column(
                        children: [
                          Text('Experiencia Base: ${_pokemon!.baseExperience}'),
                          Text('Altura: ${_pokemon!.height / 10} m | Peso: ${_pokemon!.weight / 10} kg'),
                          const Divider(),
                          const Text('Tipos:', style: TextStyle(fontWeight: FontWeight.bold)),
                          Wrap(spacing: 8, children: _pokemon!.types.map((t) => Chip(label: Text(t))).toList()),
                          const Text('Habilidades:', style: TextStyle(fontWeight: FontWeight.bold)),
                          Wrap(spacing: 8, children: _pokemon!.abilities.map((a) => Chip(label: Text(a), backgroundColor: Colors.amber.shade100)).toList()),
                        ],
                      ),
                    )
                  ],
                ),
              )
            ]
          ],
        ),
      ),
    );
  }
}

