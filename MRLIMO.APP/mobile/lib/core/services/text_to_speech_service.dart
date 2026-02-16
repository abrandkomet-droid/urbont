import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

/// Text-to-Speech Service for URBONT
/// Converts text to audio using Google Cloud Text-to-Speech API
class TextToSpeechService {
  // Google Cloud Text-to-Speech API key
  static const String _apiKey = 'AIzaSyCWnSzJwbxjwbBwZPGkQqxk5r78MHb34fg';
  static const String _endpoint = 'https://texttospeech.googleapis.com/v1/text:synthesize';
  
  /// Synthesizes speech from text
  /// Returns the path to the generated audio file
  Future<Map<String, dynamic>> synthesizeSpeech(
    String text, {
    String languageCode = 'en-US', // or 'es-ES' for Spanish
    String voiceName = 'en-US-Standard-A', // or 'es-ES-Standard-A'
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_endpoint?key=$_apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'input': {
            'text': text,
          },
          'voice': {
            'languageCode': languageCode,
            'name': voiceName,
          },
          'audioConfig': {
            'audioEncoding': 'MP3',
            'pitch': 0.0,
            'speakingRate': 1.0,
          },
        }),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final audioContent = data['audioContent'] as String;
        
        // Decode base64 audio
        final audioBytes = base64Decode(audioContent);
        
        // Save to temporary file
        final tempDir = Directory.systemTemp;
        final audioFile = File('${tempDir.path}/tts_${DateTime.now().millisecondsSinceEpoch}.mp3');
        await audioFile.writeAsBytes(audioBytes);
        
        return {
          'audioPath': audioFile.path,
          'success': true,
        };
      }
      
      return {
        'audioPath': '',
        'success': false,
        'error': 'TTS API error: ${response.statusCode}',
      };
    } catch (e) {
      print('Text-to-Speech error: $e');
      return {
        'audioPath': '',
        'success': false,
        'error': e.toString(),
      };
    }
  }
  
  /// Synthesizes speech with automatic voice selection based on language
  Future<Map<String, dynamic>> synthesizeWithAutoVoice(String text, String languageCode) async {
    String voiceName;
    
    if (languageCode == 'es' || languageCode == 'es-ES') {
      voiceName = 'es-ES-Standard-A'; // Spanish female voice
      languageCode = 'es-ES';
    } else {
      voiceName = 'en-US-Standard-A'; // English female voice
      languageCode = 'en-US';
    }
    
    return synthesizeSpeech(text, languageCode: languageCode, voiceName: voiceName);
  }
}
