import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../providers/app_providers.dart';
import '../models/gender_model.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/error_card.dart';

class GenderScreen extends ConsumerStatefulWidget {
  const GenderScreen({super.key});
  @override
  ConsumerState<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends ConsumerState<GenderScreen> {
  final _controller = TextEditingController();
  GenderModel? _result;
  bool _loading = false;
  String? _error;

  void _search() async {
    if (_controller.text.isEmpty) return;
    setState(() { _loading = true; _error = null; _result = null; });
    try {
      final data = await ref.read(apiServiceProvider).predictGender(_controller.text);
      setState(() { _result = data; });
    } catch (e) {
      setState(() { _error = 'No se pudieron recuperar datos válidos.'; });
    } finally {
      setState(() { _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    Color cardColor = Colors.white;
    IconData genderIcon = Icons.help_outline;
    if (_result != null && _result!.gender != 'unknown') {
      cardColor = _result!.gender == 'male' ? Colors.blue.shade50 : Colors.pink.shade50;
      genderIcon = _result!.gender == 'male' ? Icons.male : Icons.female;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Predicción de Género')),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Escribe un nombre',
                suffixIcon: IconButton(icon: const Icon(Icons.search), onPressed: _search),
              ),
              onSubmitted: (_) => _search(),
            ),
            const SizedBox(height: 20),
            if (_loading) SpinKitWanderingCubes(color: Theme.of(context).colorScheme.primary, size: 50.0),
            if (_error != null) ErrorCard(message: _error!),
            if (_result != null) ...[
              if (_result!.gender == 'unknown')
                const ErrorCard(message: 'No pudo determinarse el género para este nombre.')
              else
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  width: double.infinity,
                  child: Card(
                    color: cardColor,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      key: const Key('gender_card_padding'),
                      child: Column(
                        children: [
                          Icon(genderIcon, size: 80, color: _result!.gender == 'male' ? Colors.blue : Colors.pink),
                          const SizedBox(height: 16),
                          Text(_result!.name.toUpperCase(), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text('Género Predicho: ${_result!.gender == 'male' ? 'Masculino' : 'Femenino'}', style: const TextStyle(fontSize: 18)),
                          Text('Probabilidad: ${(_result!.probability * 100).toStringAsFixed(1)}%', style: TextStyle(color: Colors.grey.shade700)),
                        ],
                      ),
                    ),
                  ),
                )
            ]
          ],
        ),
      ),
    );
  }
}

