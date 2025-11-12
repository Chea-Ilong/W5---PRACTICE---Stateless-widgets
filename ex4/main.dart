import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text('Weather App'),
          actions: const [Icon(Icons.menu, color: Colors.white)],
        ),
        body: Padding(
          padding: const EdgeInsets.all(4),
          child: ListView(
            // scrollable list
            children: [
              WeatherCard(
                city: "Phnom Penh",
                weatherImage: "lib/W5/ex4/assets/cloudy.png",
                minTemp: 10.0,
                maxTemp: 30.0,
                currentTemp: 12.2,
                gradient: LinearGradient(
                  colors: [Colors.purple[400]!, Colors.purple[600]!],
                ),
              ),
              SizedBox(height: 10),
              WeatherCard(
                city: "Paris",
                weatherImage: "lib/W5/ex4/assets/sunnyCloudy.png",
                minTemp: 12.0,
                maxTemp: 32.0,
                currentTemp: 15.0,
                gradient: LinearGradient(
                  colors: [Colors.cyan[400]!, Colors.cyan[600]!],
                ),
              ),
              SizedBox(height: 10),
              WeatherCard(
                city: "Rome",
                weatherImage: "lib/W5/ex4/assets/sunny.png",
                minTemp: 14.0,
                maxTemp: 35.0,
                currentTemp: 20.0,
                gradient: LinearGradient(
                  colors: [Colors.pink[300]!, Colors.pink[600]!],
                ),
              ),
              SizedBox(height: 10),
              WeatherCard(
                city: "Toulouse",
                weatherImage: "lib/W5/ex4/assets/veryCloudy.png",
                minTemp: 8.0,
                maxTemp: 28.0,
                currentTemp: 10.0,
                gradient: LinearGradient(
                  colors: [Colors.orange[300]!, Colors.orange[600]!],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class WeatherCard extends StatelessWidget {
  final String city;
  final String weatherImage;
  final double minTemp;
  final double maxTemp;
  final double currentTemp;
  final Gradient gradient;

  const WeatherCard({
    super.key,
    required this.city,
    required this.weatherImage,
    required this.minTemp,
    required this.maxTemp,
    required this.currentTemp,
    this.gradient = const LinearGradient(
      colors: [Colors.purple, Colors.purple],
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 8,
      clipBehavior: Clip.hardEdge,
      child: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: Stack(
          children: [
            Positioned(
              right: -60,
              top: -30,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundImage: AssetImage(weatherImage),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            city,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text("Min ${minTemp.toStringAsFixed(1)}°C",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                              )),
                          Text("Max ${maxTemp.toStringAsFixed(1)}°C",
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.8))),
                        ],
                      ),
                      const Spacer(),
                      Column(
                        children: [
                          Text(
                            "${currentTemp.toStringAsFixed(1)}°C",
                            style: const TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
