import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF0F5), // Warna pink muda
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Nama Kota
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: Center(
                child: Text(
                  'Malang',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            // Suhu Besar
            Text(
              '25°',
              style: TextStyle(
                fontSize: 100,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Cuaca Mingguan
            Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  WeatherItem(
                    day: 'Minggu',
                    icon: Icons.sunny,
                    temp: '20°C',
                  ),
                  WeatherItem(
                    day: 'Senin',
                    icon: Icons.cloudy_snowing,
                    temp: '23°C',
                  ),
                  WeatherItem(
                    day: 'Selasa',
                    icon: Icons.cloud,
                    temp: '22°C',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  WeatherItem({required this.day, required this.icon, required this.temp});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          day,
          style: TextStyle(
            fontSize: 16,
          ),
        ),
        SizedBox(height: 6),
        Icon(
          icon,
          size: 30,
          color: Colors.black,
        ),
        SizedBox(height: 6),
        Text(
          temp,
          style: TextStyle(
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
