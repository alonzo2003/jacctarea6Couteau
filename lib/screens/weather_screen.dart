import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import '../providers/app_providers.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/error_card.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherFutureProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Clima RD')),
      drawer: const CustomDrawer(),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(weatherFutureProvider.future),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          child: weatherAsync.when(
            loading: () => const SizedBox(height: 400, child: Center(child: SpinKitDoubleBounce(color: Colors.blue, size: 50.0))),
            error: (err, stack) => const ErrorCard(message: 'Error al recuperar datos climatológicos.'),
            data: (weather) {
              return Column(
                children: [
                  Card(
                    color: Colors.blue.shade100,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      key: const Key('weather_card_padding'),
                      child: Column(
                        children: [
                          Text(weather.cityName, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                          Text(DateFormat('dd MMMM yyyy, hh:mm a').format(DateTime.now()), style: TextStyle(color: Colors.grey.shade700)),
                          const SizedBox(height: 16),
                          Image.network(weather.iconUrl, height: 100, width: 100),
                          const SizedBox(height: 16),
                          Text('${weather.temperature}°C', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900)),
                          Text(weather.description, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            key: const Key('humidity_card_padding'),
                            child: Column(
                              children: [
                                const Icon(Icons.water_drop, color: Colors.blue),
                                const Text('Humedad'),
                                Text('${weather.humidity}%', style: const TextStyle(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            key: const Key('wind_card_padding'),
                            child: Column(
                              children: [
                                const Icon(Icons.air, color: Colors.teal),
                                const Text('Viento'),
                                Text('${weather.windSpeed} km/h', style: const TextStyle(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: () => ref.refresh(weatherFutureProvider),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Actualizar Clima'),
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}