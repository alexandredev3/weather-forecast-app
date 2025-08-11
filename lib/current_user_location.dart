class CurrentUserLocation {
  final double latitude;
  final double longitude;

  const CurrentUserLocation({required this.latitude, required this.longitude});

  factory CurrentUserLocation.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {'latitude': double latitude, 'longitude': double longitude} =>
        CurrentUserLocation(latitude: latitude, longitude: longitude),
      _ => throw const FormatException('Invalid JSON format'),
    };
  }
}
