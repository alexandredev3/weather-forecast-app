class OpenWeatherResponseDto {
  final double temp;
  final double feelsLike;
  final double humidity;
  final double windSpeed;
  final List<({String description})> weather;
  final List<
    ({double max, double min, double sunrise, double sunset, String summary})
  >
  daily;

  OpenWeatherResponseDto({
    required this.temp,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.weather,
    required this.daily,
  });

  factory OpenWeatherResponseDto.fromJson(Map<String, dynamic> json) {
    return OpenWeatherResponseDto(
      temp: (json['current']['temp'] as num).toDouble(),
      feelsLike: (json['current']['feels_like'] as num).toDouble(),
      humidity: (json['current']['humidity'] as num).toDouble(),
      windSpeed: (json['current']['wind_speed'] as num).toDouble(),
      weather: (json['current']['weather'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map<({String description})>(
            (e) => (description: e['description'] as String),
          )
          .toList(),
      daily: (json['daily'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map<
            ({
              double max,
              double min,
              double sunrise,
              double sunset,
              String summary,
            })
          >(
            (e) => (
              max: ((e['temp'] as Map<String, dynamic>)['max'] as num)
                  .toDouble(),
              min: ((e['temp'] as Map<String, dynamic>)['min'] as num)
                  .toDouble(),
              sunrise: (e['sunrise'] as num).toDouble(),
              sunset: (e['sunset'] as num).toDouble(),
              summary: e['summary'] as String,
            ),
          )
          .toList(),
    );
  }
}
