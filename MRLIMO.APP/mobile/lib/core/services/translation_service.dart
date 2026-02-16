import 'package:http/http.dart' as http;
import 'dart:convert';

/// Translation Service for URBONT
/// Handles text and voice translation between English and Spanish
class TranslationService {
  // Google Cloud Translation API key
  static const String _apiKey = 'AIzaSyCWnSzJwbxjwbBwZPGkQqxk5r78MHb34fg';
  static const String _translationEndpoint = 'https://translation.googleapis.com/language/translate/v2';
  
  // Cache for translations to avoid redundant API calls
  final Map<String, String> _translationCache = {};
  
  /// Detects the language of the given text
  /// Returns 'en' for English, 'es' for Spanish, or 'unknown'
  Future<String> detectLanguage(String text) async {
    if (text.trim().isEmpty) return 'unknown';
    
    try {
      final response = await http.post(
        Uri.parse('$_translationEndpoint/detect?key=$_apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'q': text}),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final detections = data['data']['detections'][0];
        if (detections.isNotEmpty) {
          return detections[0]['language'] as String;
        }
      }
    } catch (e) {
      print('Language detection error: $e');
    }
    
    // Fallback: Simple heuristic detection
    return _simpleLanguageDetection(text);
  }
  
  /// Simple language detection based on common words
  String _simpleLanguageDetection(String text) {
    final lowerText = text.toLowerCase();
    
    // Spanish indicators
    final spanishWords = ['hola', 'gracias', 'por favor', 'sí', 'no', 'buenos', 'días', 'cómo', 'está', 'dónde'];
    final spanishCount = spanishWords.where((word) => lowerText.contains(word)).length;
    
    // English indicators
    final englishWords = ['hello', 'thanks', 'please', 'yes', 'how', 'are', 'you', 'where', 'when', 'what'];
    final englishCount = englishWords.where((word) => lowerText.contains(word)).length;
    
    if (spanishCount > englishCount) return 'es';
    if (englishCount > spanishCount) return 'en';
    
    return 'unknown';
  }
  
  /// Translates text from one language to another
  /// Uses cache to avoid redundant API calls
  Future<String> translateText(String text, String fromLang, String toLang) async {
    if (text.trim().isEmpty) return text;
    if (fromLang == toLang) return text;
    
    // Check cache
    final cacheKey = '$text|$fromLang|$toLang';
    if (_translationCache.containsKey(cacheKey)) {
      return _translationCache[cacheKey]!;
    }
    
    try {
      final response = await http.post(
        Uri.parse(_translationEndpoint),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'q': text,
          'source': fromLang,
          'target': toLang,
          'format': 'text',
          'key': _apiKey,
        }),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final translatedText = data['data']['translations'][0]['translatedText'] as String;
        
        // Cache the result
        _translationCache[cacheKey] = translatedText;
        
        return translatedText;
      } else {
        print('Translation API error: ${response.statusCode}');
        return _mockTranslation(text, fromLang, toLang);
      }
    } catch (e) {
      print('Translation error: $e');
      return _mockTranslation(text, fromLang, toLang);
    }
  }
  
  /// Mock translation for development/testing
  /// TODO: Remove when Google Cloud Translation API is configured
  String _mockTranslation(String text, String fromLang, String toLang) {
    // Simple mock translations for common phrases
    final mockTranslations = {
      'en|es': {
        'Hello': 'Hola',
        'Thank you': 'Gracias',
        'Please': 'Por favor',
        'Yes': 'Sí',
        'No': 'No',
        'How are you?': '¿Cómo estás?',
        'Where are you?': '¿Dónde estás?',
        'I am on my way': 'Voy en camino',
        'I have arrived': 'He llegado',
        'Good morning': 'Buenos días',
        'Good afternoon': 'Buenas tardes',
        'Good evening': 'Buenas noches',
      },
      'es|en': {
        'Hola': 'Hello',
        'Gracias': 'Thank you',
        'Por favor': 'Please',
        'Sí': 'Yes',
        'No': 'No',
        '¿Cómo estás?': 'How are you?',
        '¿Dónde estás?': 'Where are you?',
        'Voy en camino': 'I am on my way',
        'He llegado': 'I have arrived',
        'Buenos días': 'Good morning',
        'Buenas tardes': 'Good afternoon',
        'Buenas noches': 'Good evening',
      },
    };
    
    final key = '$fromLang|$toLang';
    if (mockTranslations.containsKey(key)) {
      return mockTranslations[key]![text] ?? '[Translation: $text]';
    }
    
    return '[Translation: $text]';
  }
  
  /// Auto-translates text by detecting source language
  /// Translates to the opposite language (EN <-> ES)
  Future<Map<String, String>> autoTranslate(String text) async {
    final detectedLang = await detectLanguage(text);
    final targetLang = detectedLang == 'en' ? 'es' : 'en';
    
    final translatedText = await translateText(text, detectedLang, targetLang);
    
    return {
      'original': text,
      'originalLang': detectedLang,
      'translated': translatedText,
      'translatedLang': targetLang,
    };
  }
  
  /// Translates voice message (audio file)
  /// TODO: Implement with Google Cloud Speech-to-Text + Text-to-Speech
  Future<Map<String, dynamic>> translateVoice(
    String audioFilePath,
    String fromLang,
    String toLang,
  ) async {
    // TODO: Implement voice translation
    // 1. Use Google Cloud Speech-to-Text to transcribe audio
    // 2. Translate the transcribed text
    // 3. Use Google Cloud Text-to-Speech to generate translated audio
    
    return {
      'originalAudio': audioFilePath,
      'transcribedText': '[Transcribed text]',
      'translatedText': '[Translated text]',
      'translatedAudio': '[Path to translated audio]',
    };
  }
  
  /// Clears the translation cache
  void clearCache() {
    _translationCache.clear();
  }
  
  /// Gets cache size
  int getCacheSize() {
    return _translationCache.length;
  }
}
