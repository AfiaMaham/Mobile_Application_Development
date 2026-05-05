import 'package:flutter/material.dart';
import 'weather_model.dart';
import 'weather_service.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather Lab',
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _service = WeatherService();
  final TextEditingController _cityController = TextEditingController();

  Future<Weather>? _weatherFuture;

  void _searchWeather() async {
    try {
      final coords =
          await _service.fetchCoordinates(_cityController.text);

      setState(() {
        _weatherFuture =
            _service.fetchWeather(coords['lat']!, coords['lon']!);
      });
    } catch (e) {
      setState(() {
        _weatherFuture = Future.error(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'Enter city',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: _searchWeather,
              child: const Text('Search'),
            ),

            const SizedBox(height: 20),

            if (_weatherFuture != null)
              Expanded(
                child: FutureBuilder<Weather>(
                  future: _weatherFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                          child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(
                          child: Text('Error: ${snapshot.error}'));
                    } else if (snapshot.hasData) {
                      final weather = snapshot.data!;

                      return Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Text(
                            weather.cityName,
                            style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),

                          Image.network(
                            'https://openweathermap.org/img/wn/${weather.icon}@2x.png',
                          ),

                          const SizedBox(height: 10),

                          Text(
                            '${weather.temperature.toStringAsFixed(1)}°C',
                            style: const TextStyle(fontSize: 40),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            weather.description,
                            style: const TextStyle(fontSize: 20),
                          ),
                        ],
                      );
                    }
                    return const Text('Search a city');
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}