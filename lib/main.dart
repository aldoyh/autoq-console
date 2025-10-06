import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'src/theme.dart';
import 'src/services/prayer_service.dart';
import 'src/models/prayer_time.dart';

void main() {
  runApp(const AutoQApp());
}

class AutoQApp extends StatelessWidget {
  const AutoQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AutoQ Live OBS Layer System',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<PrayerTimes> _prayerTimesFuture;
  final PrayerService _prayerService = PrayerService();

  @override
  void initState() {
    super.initState();
    _prayerTimesFuture = _prayerService.fetchPrayerTimes();
  }

  void _fetchPrayerTimes() {
    setState(() {
      _prayerTimesFuture = _prayerService.fetchPrayerTimes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AutoQ Admin Panel'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchPrayerTimes,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to the AutoQ Admin Panel!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildPrayerTimesSection(),
            const SizedBox(height: 20),
            const Text(
              'Dashboard',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildDashboardCard(
                    'Image Placeholder',
                    Icons.image,
                    () {},
                  ),
                  _buildDashboardCard(
                    'Lower Third',
                    Icons.text_fields,
                    () {},
                  ),
                  _buildDashboardCard(
                    'News Ticker',
                    Icons.new_releases,
                    () {},
                  ),
                   _buildDashboardCard(
                    'Sponsors',
                    Icons.business,
                    () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrayerTimesSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prayer Times (Bahrain)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            FutureBuilder<PrayerTimes>(
              future: _prayerTimesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (snapshot.hasData) {
                  final prayerTimes = snapshot.data!;
                  return Column(
                    children: [
                      _buildPrayerTimeRow('Fajr', prayerTimes.fajr),
                      _buildPrayerTimeRow('Dhuhr', prayerTimes.dhuhr),
                      _buildPrayerTimeRow('Asr', prayerTimes.asr),
                      _buildPrayerTimeRow('Maghrib', prayerTimes.maghrib),
                      _buildPrayerTimeRow('Isha', prayerTimes.isha),
                    ],
                  );
                } else {
                  return const Center(child: Text('No data available'));
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrayerTimeRow(String prayer, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(prayer, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(time),
        ],
      ),
    );
  }

  Widget _buildDashboardCard(
      String title, IconData icon, VoidCallback onTap) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Theme.of(context).primaryColor),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
