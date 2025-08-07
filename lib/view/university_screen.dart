import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_api/view/kistu_screen.dart';
import 'package:weather_api/view/weather_screen.dart';
import '../view_model/university_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class UniversityScreen extends StatefulWidget {
  const UniversityScreen({super.key});

  @override
  State<UniversityScreen> createState() => _UniversityScreenState();
}

class _UniversityScreenState extends State<UniversityScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<UniversityProvider>(context, listen: false).fetchUniversities();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UniversityProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Universities in US")),
      body:
          provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: provider.universities.length,
                itemBuilder: (context, index) {
                  final uni = provider.universities[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4),
                    child: Card(
                      elevation: 4.0,
                      color: Colors.lightGreen[200],
                      child: ListTile(
                        title: Text(uni.name ?? ''),
                        subtitle: Text(uni.country?.name ?? ''),
                        trailing: IconButton(
                          icon: const Icon(Icons.open_in_browser),
                          onPressed: () {
                            if (uni.webPages != null && uni.webPages!.isNotEmpty) {
                              launchUrl(Uri.parse(uni.webPages!.first));
                            }
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),

              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const KistuScreen()),);
              },
              child: const Text("Kistu"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const WeatherScreen()),);
              },
              child: const Text("Weather"),
            ),
          ],
        ),
      ),
    );
  }
}
