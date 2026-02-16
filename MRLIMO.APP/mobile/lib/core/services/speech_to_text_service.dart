import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

/// Speech-to-Text Service for URBONT
/// Converts audio to text using Google Cloud Speech-to-Text API
class SpeechToTextService {
  // Google Cloud Speech-to-Text API key
  static const String _apiKey = 'AIzaSyCWnSzJwbxjwbBwZPGkQqxk5r78MHb34fg';
  static const String _endpoint = 'https://speech.googleapis.com/v1/speech:recognize';
  
  /// Transcribes audio file to text
  /// Returns the transcribed text and detected language
  Future<Map<String, dynamic>> transcribeAudio(
    String audioFilePath, {
    String languageCode = 'en-US', // or 'es-ES' for Spanish
  }) async {
    try {
      // Read audio file
      final audioFile = File(audioFilePath);
      final audioBytes = await audioFile.readAsBytes();
      final base64Audio = base64Encode(audioBytes);
      
      // Prepare request
      final response = await http.post(
        Uri.parse('$_endpoint?key=$_apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'config': {
            'encoding': 'LINEAR16',
            'sampleRateHertz': 16000,
            'languageCode': languageCode,
            'enableAutomaticPunctuation': true,
          },
          'audio': {
            'content': base64Audio,
          },
        }),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        if (data['results'] != null && data['results'].isNotEmpty) {
          final transcript = data['results'][0]['alternatives'][0]['transcript'] as String;
          final confidence = data['results'][0]['alternatives'][0]['confidence'] as double;
          
          return {
            'transcript': transcript,
            'confidence': confidence,
            'languageCode': languageCode,
            'success': true,
          };
        }
      }
      
      return {
        'transcript': '',
        'confidence': 0.0,
        'languageCode': languageCode,
        'success': false,
        'error': 'No transcription results',
      };
    } catch (e) {
      print('Speech-to-Text error: $e');
      return {
        'transcript': '',
        'confidence': 0.0,
        'languageCode': languageCode,
        'success': false,
        'error': e.toString(),
      };
    }
  }
  
  /// Transcribes audio with automatic language detection
  /// Tries both English and Spanish
  Future<Map<String, dynamic>> transcribeWithAutoDetect(String audioFilePath) async {
    // Try English first
    var result = await transcribeAudio(audioFilePath, languageCode: 'en-US');
    
    if (result['success'] && result['confidence'] > 0.7) {
      return result;
    }
    
    // Try Spanish
    result = await transcribeAudio(audioFilePath, languageCode: 'es-ES');
    
    return result;
  }
}
