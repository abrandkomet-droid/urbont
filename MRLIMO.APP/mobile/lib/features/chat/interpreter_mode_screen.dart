import 'package:flutter/material.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../core/services/translation_service.dart';
import '../../../shared/widgets/urbont_app_bar.dart';

class InterpreterModeScreen extends StatefulWidget {
  const InterpreterModeScreen({super.key});
  
  @override
  State<InterpreterModeScreen> createState() => _InterpreterModeScreenState();
}

class _InterpreterModeScreenState extends State<InterpreterModeScreen> {
  final _translationService = TranslationService();
  
  bool _isRecordingPassenger = false;
  bool _isRecordingDriver = false;
  bool _isProcessing = false;
  
  final List<Map<String, dynamic>> _translationHistory = [];
  
  void _startRecording(String speaker) async {
    setState(() {
      if (speaker == 'passenger') {
        _isRecordingPassenger = true;
      } else {
        _isRecordingDriver = true;
      }
    });
    
    // TODO: Implement actual voice recording with speech_to_text package
    
    // Simulate recording delay
    await Future.delayed(const Duration(seconds: 2));
    
    _stopRecording(speaker);
  }
  
  void _stopRecording(String speaker) async {
    setState(() {
      if (speaker == 'passenger') {
        _isRecordingPassenger = false;
      } else {
        _isRecordingDriver = false;
      }
      _isProcessing = true;
    });
    
    // Mock transcription and translation
    final mockTranscriptions = {
      'passenger': 'Where is the nearest gas station?',
      'driver': '¿Dónde está la gasolinera más cercana?',
    };
    
    final transcribedText = mockTranscriptions[speaker]!;
    final fromLang = speaker == 'passenger' ? 'en' : 'es';
    final toLang = speaker == 'passenger' ? 'es' : 'en';
    
    // Translate
    final translatedText = await _translationService.translateText(
      transcribedText,
      fromLang,
      toLang,
    );
    
    // Add to history
    setState(() {
      _translationHistory.insert(0, {
        'speaker': speaker,
        'originalText': transcribedText,
        'originalLang': fromLang,
        'translatedText': translatedText,
        'translatedLang': toLang,
        'timestamp': DateTime.now(),
      });
      _isProcessing = false;
    });
    
    // TODO: Play translated audio with text_to_speech package
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Interpreter Mode',
        showBackButton: true,
      ),
      body: Column(
        children: [
          // Info Banner
          Container(
            padding: const EdgeInsets.all(URBONTSpacing.md),
            color: URBONTColors.accent.withOpacity(0.1),
            child: Row(
              children: [
                const Icon(Icons.interpreter_mode, color: URBONTColors.accent),
                const SizedBox(width: URBONTSpacing.sm),
                Expanded(
                  child: Text(
                    'Tap and hold to speak. Release to translate.',
                    style: URBONTTypography.body.copyWith(
                      color: URBONTColors.accent,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Main Recording Area
          Expanded(
            child: Column(
              children: [
                // Passenger Button (Top Half)
                Expanded(
                  child: GestureDetector(
                    onLongPressStart: (_) => _startRecording('passenger'),
                    onLongPressEnd: (_) => _stopRecording('passenger'),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            _isRecordingPassenger
                                ? URBONTColors.accent
                                : URBONTColors.accent.withOpacity(0.1),
                            _isRecordingPassenger
                                ? URBONTColors.accent.withOpacity(0.8)
                                : URBONTColors.accent.withOpacity(0.05),
                          ],
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: _isRecordingPassenger
                                  ? Colors.white
                                  : URBONTColors.accent,
                              shape: BoxShape.circle,
                              boxShadow: _isRecordingPassenger
                                  ? [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.5),
                                        blurRadius: 20,
                                        spreadRadius: 10,
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Icon(
                              _isRecordingPassenger ? Icons.mic : Icons.mic_none,
                              size: 60,
                              color: _isRecordingPassenger
                                  ? URBONTColors.accent
                                  : Colors.white,
                            ),
                          ),
                          const SizedBox(height: URBONTSpacing.lg),
                          Text(
                            '🇺🇸 PASSENGER',
                            style: URBONTTypography.h2.copyWith(
                              color: _isRecordingPassenger
                                  ? Colors.white
                                  : URBONTColors.accent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: URBONTSpacing.sm),
                          Text(
                            _isRecordingPassenger
                                ? 'Listening...'
                                : 'Hold to speak in English',
                            style: URBONTTypography.body.copyWith(
                              color: _isRecordingPassenger
                                  ? Colors.white
                                  : URBONTColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                // Divider
                Container(
                  height: 2,
                  color: URBONTColors.border,
                ),
                
                // Driver Button (Bottom Half)
                Expanded(
                  child: GestureDetector(
                    onLongPressStart: (_) => _startRecording('driver'),
                    onLongPressEnd: (_) => _stopRecording('driver'),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            _isRecordingDriver
                                ? URBONTColors.primary.withOpacity(0.8)
                                : URBONTColors.primary.withOpacity(0.05),
                            _isRecordingDriver
                                ? URBONTColors.primary
                                : URBONTColors.primary.withOpacity(0.1),
                          ],
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: _isRecordingDriver
                                  ? Colors.white
                                  : URBONTColors.primary,
                              shape: BoxShape.circle,
                              boxShadow: _isRecordingDriver
                                  ? [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.5),
                                        blurRadius: 20,
                                        spreadRadius: 10,
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Icon(
                              _isRecordingDriver ? Icons.mic : Icons.mic_none,
                              size: 60,
                              color: _isRecordingDriver
                                  ? URBONTColors.primary
                                  : Colors.white,
                            ),
                          ),
                          const SizedBox(height: URBONTSpacing.lg),
                          Text(
                            '🇪🇸 DRIVER',
                            style: URBONTTypography.h2.copyWith(
                              color: _isRecordingDriver
                                  ? Colors.white
                                  : URBONTColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: URBONTSpacing.sm),
                          Text(
                            _isRecordingDriver
                                ? 'Escuchando...'
                                : 'Mantén presionado para hablar en español',
                            style: URBONTTypography.body.copyWith(
                              color: _isRecordingDriver
                                  ? Colors.white
                                  : URBONTColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Processing Indicator
          if (_isProcessing)
            Container(
              padding: const EdgeInsets.all(URBONTSpacing.md),
              color: URBONTColors.warning.withOpacity(0.1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: URBONTSpacing.sm),
                  Text(
                    'Translating...',
                    style: URBONTTypography.body.copyWith(
                      color: URBONTColors.warning,
                    ),
                  ),
                ],
              ),
            ),
          
          // Translation History
          if (_translationHistory.isNotEmpty)
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: URBONTColors.surface,
                border: Border(
                  top: BorderSide(color: URBONTColors.border),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(URBONTSpacing.md),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Recent Translations', style: URBONTTypography.label),
                        TextButton(
                          onPressed: () {
                            setState(() => _translationHistory.clear());
                          },
                          child: const Text('Clear'),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: URBONTSpacing.md),
                      itemCount: _translationHistory.length,
                      itemBuilder: (context, index) {
                        final item = _translationHistory[index];
                        final isPassenger = item['speaker'] == 'passenger';
                        
                        return Padding(
                          padding: const EdgeInsets.only(bottom: URBONTSpacing.sm),
                          child: Container(
                            padding: const EdgeInsets.all(URBONTSpacing.sm),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(URBONTRadius.md),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      isPassenger ? '🇺🇸' : '🇪🇸',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      item['originalText'] as String,
                                      style: URBONTTypography.caption,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Text(
                                      isPassenger ? '🇪🇸' : '🇺🇸',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        item['translatedText'] as String,
                                        style: URBONTTypography.caption.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: URBONTColors.accent,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
