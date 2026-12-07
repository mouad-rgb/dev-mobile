class Constants {
  // Run with: flutter run --dart-define=TMDB_KEY=yourkey
  // or paste your key as defaultValue while learning.
  static const apiKey = String.fromEnvironment('TMDB_KEY', defaultValue: 'a0e465c78d0850d66be15313e6646c9f');
  static const baseUrl = 'https://api.themoviedb.org/3';
  static const imageBase = 'https://image.tmdb.org/t/p/w500';
}