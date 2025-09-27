import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'modal.dart';

class WeatherProvider extends ChangeNotifier {
  WeatherModel? weather;
  WeatherState state = WeatherState.idle;
  String errorMessage = '';
  City currentCity = City.vijayawada;
  TextEditingController controller = TextEditingController();
  List<String> filtered = City.values.map((e) => e.fullName).toList();

  Future<void> fetchWeather() async {
    state = WeatherState.loading;
    notifyListeners();
    double lat = currentCity.lat;
    double lon = currentCity.lon;

    String url = 'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true&hourly=relative_humidity_2m,uv_index';

    // Uri uri = Uri.https('api.open-meteo.com', '/v1/forecast', {'latitude': lat.toString(), 'longitude': lon.toString(), 'current_weather': 'true', 'hourly': 'relative_humidity_2m,uv_index'});

    try {
      http.Response resp = await http.get(Uri.parse(url));
      if (resp.statusCode == 200) {
        dynamic body = json.decode(resp.body);
        weather = WeatherModel.fromJson(body, currentCity.name);
        state = WeatherState.loaded;
      } else {
        state = WeatherState.error;
        errorMessage = 'Server error: ${resp.statusCode}';
      }
    } catch (e) {
      state = WeatherState.error;
      errorMessage = 'Error: $e';
    }
    notifyListeners();
  }

  // Future<void> fetchWeather() async {
  //   state = WeatherState.loading;
  //   errorMessage = '';
  //   notifyListeners();

  //   Uri  uri = Uri.parse('https://api.openweathermap.org/data/2.5/weather?q=${Uri.encodeComponent(currentCity.fullName)}&appid=bd5e378503939ddaee76f12ad7a97608&units=metric');

  //   try {
  //     final resp = await http.get(uri).timeout(const Duration(seconds: 12));

  //     if (resp.statusCode == 200) {
  //       final Map<String, dynamic> body = json.decode(resp.body);
  //       weather = WeatherModel.fromJson(body, currentCity.fullName);
  //       state = WeatherState.loaded;
  //     } else if (resp.statusCode == 404) {
  //       weather = null;
  //       state = WeatherState.notFound;
  //     } else {
  //       weather = null;
  //       state = WeatherState.error;
  //       errorMessage = 'Server error: ${resp.statusCode}';
  //     }
  //   } on SocketException catch (_) {
  //     state = WeatherState.error;
  //     errorMessage = 'No internet connection. Please check your network.';
  //   } on TimeoutException catch (_) {
  //     state = WeatherState.error;
  //     errorMessage = 'Request timed out. Try again.';
  //   } catch (e) {
  //     state = WeatherState.error;
  //     errorMessage = 'Unexpected error: $e';
  //   }

  //   notifyListeners();
  // }

  void updateCity(City city) {
    if (city != currentCity) {
      currentCity = city;
      notifyListeners();
      fetchWeather();
    }
  }

  void validateCity(String input) {
    String query = input.trim().toLowerCase();
    City? selected = City.values.where((c) => c.name.toLowerCase() == query).firstOrNull;

    if (selected == null) {
      state = WeatherState.notFound;
    } else {
      updateCity(selected);
    }

    notifyListeners();
  }

  void onCityChanged(String val) {
    String q = val.toLowerCase();
    List<String> enumNames = City.values.map((e) => e.name).toList();
    filtered = enumNames.where((s) => s.toLowerCase().contains(q)).toList();
    notifyListeners();
  }
}
