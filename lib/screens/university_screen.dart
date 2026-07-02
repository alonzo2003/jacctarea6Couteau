import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/app_providers.dart';
import '../models/university_model.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/error_card.dart';

class UniversityScreen extends ConsumerStatefulWidget {
  const UniversityScreen({super.key});
  @override
  ConsumerState<UniversityScreen> createState() => _UniversityScreenState();
}

class _UniversityScreenState extends ConsumerState<UniversityScreen> {
  final _controller = TextEditingController(text: 'Dominican Republic');
  List<UniversityModel> _universities = [];
  bool _loading = false;
  String? _error;

  void _search() async {
    if (_controller.text.isEmpty) return;
    setState(() { _loading = true; _error = null; _universities = []; });
    try {
      final data = await ref.read(apiServiceProvider).getUniversities(_controller.text);
      setState(() { _universities = data; });
    } catch (e) {
      setState(() { _error = 'Error obteniendo universidades de ese país.'; });
    } finally {
      setState(() { _loading = false; });
    }
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, _search);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Universidades por País')),
      drawer: const CustomDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'País (en inglés)',
                suffixIcon: IconButton(icon: const Icon(Icons.search), onPressed: _search),
              ),
              onSubmitted: (_) => _search(),
            ),
          ),
          if (_loading) Expanded(child: Center(child: SpinKitFadingCube(color: Theme.of(context).colorScheme.primary, size: 50.0))),
          if (_error != null) Padding(padding: const EdgeInsets.all(16.0), child: ErrorCard(message: _error!)),
          if (!_loading && _error == null)
            Expanded(
              child: ListView.builder(
                itemCount: _universities.length,
                itemBuilder: (context, index) {
                  final uni = _universities[index];
                  return Card(
                    child: ListTile(
                      title: Text(uni.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(uni.domains.isNotEmpty ? uni.domains.first : 'Sin Dominio'),
                      trailing: IconButton(
                        icon: const Icon(Icons.open_in_new, color: Colors.blue),
                        onPressed: () async {
                          if (uni.webPages.isNotEmpty) {
                            final url = Uri.parse(uni.webPages.first);
                            if (await canLaunchUrl(url)) await launchUrl(url);
                          }
                        },
                      ),
                    ),
                  );
                },
              ),
            )
        ],
      ),
    );
  }
}
