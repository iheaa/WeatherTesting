import 'package:flutter/material.dart';
import 'package:myfirstflutterapp/models/wheater_models.dart';
import 'package:myfirstflutterapp/service/weather_service.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  // api
  final _weatherService = WeatherService('502e9032ff31ecee59ed077acb4e3c2e');
  Weather? _weather;

  // fetch weather
  _fethWeather() async {
    // get current city
    //String cityName = await _weatherService.getCurrentCity();
    String cityName = "Banyumas";

    // get weather for city
    try {
      final weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
      });
    }
    // any errors
    catch (e) {
      print(e);
    }
  }

  // animation

  //init state
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    //fetch weather
    _fethWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // city
            Text(_weather?.cityName ?? "loading city.."),

            // tempt
            Text('${_weather?.temperature.round()}°C'),
          ],
        ),
      ),
    );
  }
}
