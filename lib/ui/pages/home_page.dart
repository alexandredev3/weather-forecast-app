import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weatherforecast/domain/entities/weather_entity.dart';
import 'package:weatherforecast/ui/controllers/home_controller.dart';
import 'package:weatherforecast/ui/extensions/weather_view.dart';

class HomePage extends StatefulWidget {
  final HomeController controller;
  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<WeatherEntity?> _future;
  String? _error;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<WeatherEntity?> _load() async {
    final result = await widget.controller.loadCurrentLocationForecast();
    return result.fold((failure) {
      setState(() => _error = failure.message);
      return null;
    }, (weather) => weather);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<WeatherEntity?>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (_error != null) {
              return Center(child: Text(_error!));
            }
            final weather = snapshot.data;
            if (weather == null) {
              return const Center(child: Text('No data'));
            }

            final description = weather.weather.isNotEmpty
                ? weather.weather.first.description
                : '';
            final today = weather.daily.isNotEmpty ? weather.daily.first : null;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),

                  _GlassCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.cloud_queue,
                            size: 72,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '${weather.temp}°C',
                            style: Theme.of(context).textTheme.displaySmall
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Feels like ${weather.feelsLike}°C',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(color: Colors.white70),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            description,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  if (today != null)
                    _GlassCard(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Today's Overview",
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(color: Colors.white),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Text(
                                  "${today.max.round()}°",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '/  ${today.min.round()}°',
                                  style: const TextStyle(color: Colors.white70),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    today.summary,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _SunInfo(
                                  label: 'Sunrise',
                                  time: _fmtTime(today.sunrise),
                                ),
                                _SunInfo(
                                  label: 'Sunset',
                                  time: _fmtTime(today.sunset),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          icon: Icons.air,
                          label: 'Wind',
                          value: weather.windSpeedInKmh.toString(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatCard(
                          icon: Icons.water_drop_outlined,
                          label: 'Humidity',
                          value: weather.humidityInPercentage.toString(),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _GlassCard(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            child: Text(
                              '5-Day Forecast',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(color: Colors.white),
                            ),
                          ),
                          const Divider(color: Colors.white24, height: 1),
                          ...weather.daily.asMap().entries.map((entry) {
                            final index = entry.key;
                            final d = entry.value;
                            final isToday = index == 0;
                            return ListTile(
                              dense: true,
                              title: Text(
                                isToday ? 'Today' : _weekdayFromIndex(index),
                                style: const TextStyle(color: Colors.white),
                              ),
                              subtitle: Text(
                                d.summary,
                                style: const TextStyle(color: Colors.white70),
                              ),
                              trailing: Text(
                                "${d.max.round()}°   ${d.min.round()}°",
                                style: const TextStyle(color: Colors.white),
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      backgroundColor: const Color(0xFF4BA4FF),
    );
  }

  String _fmtTime(double unix) {
    final dt = DateTime.fromMillisecondsSinceEpoch((unix * 1000).toInt());
    return DateFormat('hh:mm a').format(dt);
  }

  String _weekdayFromIndex(int index) {
    final now = DateTime.now();
    final day = now.add(Duration(days: index));
    return DateFormat('E, MMM d').format(day);
  }
}

class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),
      child: child,
    );
  }
}

class _SunInfo extends StatelessWidget {
  final String label;
  final String time;
  const _SunInfo({required this.label, required this.time});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.wb_sunny_outlined, color: Colors.white70, size: 18),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.white70)),
            Text(
              time,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
