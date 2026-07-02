import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../providers/app_providers.dart';
import '../models/age_model.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/error_card.dart';

class AgeScreen extends ConsumerStatefulWidget {
  const AgeScreen({super.key});
  @override
  ConsumerState<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends ConsumerState<AgeScreen> {
  final _controller = TextEditingController();
  AgeModel? _result;
  bool _loading = false;
  String? _error;

  void _search() async {
    if (_controller.text.isEmpty) return;
    setState(() { _loading = true; _error = null; _result = null; });
    try {
      final data = await ref.read(apiServiceProvider).predictAge(_controller.text);
      if (data.age == 0) {
        setState(() { _error = 'No se encontró registro para este nombre.'; });
      } else {
        setState(() { _result = data; });
      }
    } catch (e) {
      setState(() { _error = 'Error de red o de servidor.'; });
    } finally {
      setState(() { _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Predicción de Edad')),
      drawer: const CustomDrawer(),
      body: SingleChildScrollView(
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
            if (_loading) SpinKitWave(color: Theme.of(context).colorScheme.primary, size: 50.0),
            if (_error != null) ErrorCard(message: _error!),
            if (_result != null)
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    Image.asset(
                      _result!.imageUrl,
                      height: 400,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 250,
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.broken_image, size:100, color: Colors.grey),
                        );
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      key: const Key('age_card_padding'),
                      child: Column(
                        children: [
                          Text(_result!.name.toUpperCase(), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text('Edad Estimada: ${_result!.age} años', style: const TextStyle(fontSize: 18)),
                          const SizedBox(height: 4),
                          Chip(label: Text(_result!.category, style: const TextStyle(fontWeight: FontWeight.bold))),
                        ],
                      ),
                    ),
                  ],
                ),
              )
          ],
        ),
      ),
    );
  }
}