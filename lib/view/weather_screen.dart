import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/weather_provider.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<WeatherProvider>(context, listen: false).fetchWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("🌤️ Weather Report"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.weather == null
          ? const Center(child: Text("No data found"))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              provider.weather!.name ?? "Unknown Location",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [

                    WeatherTile(
                      icon: Icons.thermostat,
                      label: "Temperature",
                      value:
                      "${provider.weather!.main?.temp?.toStringAsFixed(1) ?? 'N/A'} K",
                    ),
                    WeatherTile(
                      icon: Icons.wb_cloudy,
                      label: "Condition",
                      value:
                      provider.weather!.weather?.first.main ?? "N/A",
                    ),
                    WeatherTile(
                      icon: Icons.water_drop,
                      label: "Humidity",
                      value:
                      "${provider.weather!.main?.humidity ?? 'N/A'}%",
                    ),
                    WeatherTile(
                      icon: Icons.air,
                      label: "Wind Speed",
                      value:
                      "${provider.weather!.wind?.speed ?? 'N/A'} m/s",
                    ),
                    WeatherTile(
                      icon: Icons.description,
                      label: "Description",
                      value: provider.weather!.weather?.first.description ??
                          "N/A",
                    ),
                    WeatherTile(
                      icon: Icons.compress,
                      label: "Pressure",
                      value:
                      "${provider.weather!.main?.pressure ?? 'N/A'} hPa",
                    ),
                    WeatherTile(
                      icon: Icons.cloud,
                      label: "Clouds",
                      value:
                      "${provider.weather!.clouds?.all ?? 'N/A'} %",),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const WeatherTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(label),
      trailing: Text(
        value,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14
        ),
      ),
    );
  }
}
