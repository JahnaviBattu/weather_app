import 'package:flutter/material.dart';
import 'modal.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;
  final VoidCallback onChangeCity;
  final AnimationController iconAnimController;

  const WeatherCard({super.key, required this.weather, required this.onChangeCity, required this.iconAnimController});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 600,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.orangeAccent, Colors.lightBlueAccent], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildWeatherIcon(weather.weatherCode),
          const SizedBox(height: 16),
          Text(
            '${weather.temp.toStringAsFixed(1)} °C',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [_metricTile('💨', '${weather.windSpeed} km/h', 'Wind'), _metricTile('💧', '${weather.humidity}%', 'Humidity'), _metricTile('🔆', '${weather.uvIndex}', 'UV Index')],
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: onChangeCity,
            icon: const Icon(Icons.location_city),
            label: const Text('Change City'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _metricTile(String emoji, String value, String label) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildWeatherIcon(int conditionId) {
    IconData iconData;
    String label;

    if (conditionId >= 200 && conditionId < 600) {
      iconData = Icons.umbrella;
      label = 'Rainy';
    } else if (conditionId >= 600 && conditionId < 700) {
      iconData = Icons.ac_unit;
      label = 'Snow';
    } else if (conditionId >= 700 && conditionId < 800) {
      iconData = Icons.filter_drama;
      label = 'Foggy';
    } else if (conditionId == 800) {
      iconData = Icons.wb_sunny;
      label = 'Clear';
    } else {
      iconData = Icons.cloud;
      label = 'Cloudy';
    }

    return Column(
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 600),
          transitionBuilder: (child, animation) => ScaleTransition(
            scale: animation,
            child: FadeTransition(opacity: animation, child: child),
          ),
          child: ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(colors: [Colors.orangeAccent, Colors.lightBlueAccent], begin: Alignment.topCenter, end: Alignment.bottomCenter).createShader(bounds),
            child: Icon(iconData, key: ValueKey(conditionId), size: 96, color: Colors.white),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
