/// Gemini API Configuration settings and model definitions.
abstract final class GeminiConfig {
  /// API key supplied at build time via `--dart-define=GEMINI_API_KEY=...`.
  /// Empty when not provided; never hardcode a key here.
  static const String defaultApiKey = String.fromEnvironment('GEMINI_API_KEY');

  /// Primary model specified: gemini-3.5-flash-lite
  static const String primaryModel = 'gemini-3.5-flash-lite';

  /// Fallback models in order of priority if experimental aliases change
  static const List<String> fallbackModels = [
    'gemini-2.0-flash',
    'gemini-1.5-flash',
    'gemini-1.5-flash-latest',
  ];

  /// Base endpoint URL for Google Generative Language API
  static const String baseUrl =
      'https://generativelanguage.googleapis.com/v1beta';

  /// Streaming endpoint builder
  static String streamUrl(String model, [String? apiKey]) {
    final key = apiKey ?? defaultApiKey;
    return '$baseUrl/models/$model:streamGenerateContent?alt=sse&key=$key';
  }

  /// Standard generate endpoint builder
  static String generateUrl(String model, [String? apiKey]) {
    final key = apiKey ?? defaultApiKey;
    return '$baseUrl/models/$model:generateContent?key=$key';
  }

  /// System instructions for BrainBox AI persona
  static const String systemInstruction =
      'You are BrainBox AI, an intelligent, helpful, and friendly AI assistant. '
      'Provide concise, well-structured, clear, and actionable responses with helpful formatting where appropriate.';
}
