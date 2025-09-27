import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'error_card.dart';
import 'loader.dart';
import 'modal.dart';
import 'not_found_card.dart';
import 'service.dart';
import 'weather_card.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _WeatherHomeState();
}

class _WeatherHomeState extends State<WeatherHome> with SingleTickerProviderStateMixin {
  late AnimationController _iconAnimController;
  late WeatherProvider service;

  @override
  void initState() {
    super.initState();
    _iconAnimController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      service = Provider.of<WeatherProvider>(context, listen: false);
      service.fetchWeather();
    });
  }

  @override
  void dispose() {
    _iconAnimController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.location_city), onPressed: _openCityPicker, tooltip: 'Change city')],
      ),
      body: SafeArea(
        child: Center(
          child: Consumer<WeatherProvider>(
            builder: (context, provider, _) {
              switch (provider.state) {
                case WeatherState.loading:
                  return const AnimatedLoader();
                case WeatherState.error:
                  return ErrorCard(message: provider.errorMessage, onRetry: () => provider.fetchWeather());
                case WeatherState.notFound:
                  return NotFoundCard(city: service.controller.text, onSearchAgain: _openCityPicker);
                case WeatherState.loaded:
                  WeatherModel weather = provider.weather!;
                  return WeatherCard(weather: weather, onChangeCity: _openCityPicker, iconAnimController: _iconAnimController);
                default:
                  return ElevatedButton(onPressed: _openCityPicker, child: const Text('Pick a city'));
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _cityPicker() {
    service.filtered = City.values.map((c) => c.fullName).toList();
    service.controller.text = '';
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Choose city', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          TextField(
            controller: service.controller,
            decoration: const InputDecoration(hintText: 'Enter city name', prefixIcon: Icon(Icons.search)),
            onChanged: service.onCityChanged,
            textInputAction: TextInputAction.search,
            onSubmitted: (v) {
              service.validateCity(v);
              Navigator.of(context).pop();
            },
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 220),
            child: service.filtered.isEmpty
                ? const Center(child: Text('No suggestions. Type full city and press enter.'))
                : ListView.separated(
                    shrinkWrap: true,
                    itemCount: service.filtered.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, i) {
                      String s = service.filtered[i];
                      return ListTile(title: Text(s), onTap: () => Navigator.of(context).pop(s));
                    },
                  ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
              const SizedBox(width: 8),
              ElevatedButton(onPressed: () => Navigator.of(context).pop(service.controller.text.trim()), child: const Text('Search')),
            ],
          ),
        ],
      ),
    );
  }

  void _openCityPicker() async {
    String? chosen = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(padding: MediaQuery.of(context).viewInsets, child: _cityPicker()),
    );
    City? selected = City.values.where((d) => d.fullName == chosen).firstOrNull;
    if (chosen != null && selected != service.currentCity) {
      _iconAnimController.forward(from: 0.0);
      service.updateCity(selected ?? City.vijayawada);
    }
  }
}
