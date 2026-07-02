import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/app_providers.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/error_card.dart';

class WordPressScreen extends ConsumerWidget {
  const WordPressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsAsync = ref.watch(wordpressFutureProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Noticias WordPress')),
      drawer: const CustomDrawer(),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(wordpressFutureProvider.future),
        child: postsAsync.when(
          loading: () => const Center(child: SpinKitCubeGrid(color: Colors.deepOrange, size: 50.0)),
          error: (err, stack) => const Padding(padding: EdgeInsets.all(16.0), child: ErrorCard(message: 'Error al conectar con la API de WordPress.')),
          data: (posts) {
            return ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Image.network('https://cdn-icons-png.flaticon.com/512/174/174881.png', height: 40, width: 40),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('TechCrunch', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                          const Text('techcrunch.com', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
                ...posts.map((post) => Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(post.featuredImageUrl, height: 180, width: double.infinity, fit: BoxFit.cover),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        key: const Key('wordpress_card_padding'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(post.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text(post.excerpt, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.black87)),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                child: const Text('Leer noticia completo'),
                                onPressed: () async {
                                  final url = Uri.parse(post.link);
                                  if (await canLaunchUrl(url)) await launchUrl(url);
                                },
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ))
              ],
            );
          },
        ),
      ),
    );
  }
}

