/// Knobs for the fake API, kept in one place.
abstract final class MockApiConfig {
  /// Fake host; requests never leave the device.
  static const String baseUrl = 'https://mock.notice101.local';

  static const String seedAsset = 'assets/mock/notices.json';

  /// The brief asks for a 5 second answer on loads so the skeletons are
  /// easy to see.
  static const Duration loadLatency = Duration(seconds: 5);

  /// Saves answer faster: the UI updates before the answer anyway, and a
  /// short wait keeps the rollback demo quick.
  static const Duration saveLatency = Duration(milliseconds: 800);
}
