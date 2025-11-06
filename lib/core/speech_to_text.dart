import 'package:GuiAssistant/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

class MicroPhone extends StatefulWidget {
  static const String id = 'MicroPhone';
  final TextEditingController textToSpeechController;
  const MicroPhone({super.key, required this.textToSpeechController});
  @override
  _MicroPhone createState() => _MicroPhone();
}

class _MicroPhone extends State<MicroPhone> {
  final TextEditingController _textController = TextEditingController();
  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  String _lastWords = "";

  void listenForPermissions() async {
    PermissionStatus status = await Permission.microphone.status;
    switch (status) {
      case PermissionStatus.denied:
        await requestForPermission();
        break;
      case PermissionStatus.granted:
        break;
      case PermissionStatus.permanentlyDenied:
        openAppSettings();
        break;
      default:
        break;
    }
  }

  Future<void> requestForPermission() async {
    await Permission.microphone.request();
  }

  @override
  void initState() {
    super.initState();
    listenForPermissions();
    if (!_speechEnabled) {
      _initSpeech();
    }
  }

  /// This has to happen only once per app
  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize();
  }

  /// Each time to start a speech recognition session
  void _startListening() async {
    _textController.clear();
    await _speechToText.listen(
      onResult: _onSpeechResult,
      listenFor: const Duration(seconds: 30),
      localeId: "en_EN",
      listenMode: ListenMode.confirmation,
    );
    setState(() {});
  }

  /// Manually stop the active speech recognition session
  /// Note that there are also timeouts that each platform enforces
  /// and the SpeechToText plugin supports setting timeouts on the
  /// listen method.
  void _stopListening() async {
    await _speechToText.stop();

    setState(() {});
  }

  /// This is the callback that the SpeechToText plugin calls when
  /// the platform returns recognized words.
  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _lastWords = '';
      _lastWords = "$_lastWords${result.recognizedWords} ";
      _textController.text = _lastWords;
      widget.textToSpeechController.text = _lastWords;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: const EdgeInsets.all(0),
      style: const ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(colors.buttonColor)),
      onPressed:
          _speechToText.isNotListening ? _startListening : _stopListening,
      icon: _speechToText.isNotListening
          ? const Icon(Icons.mic_off)
          : const Icon(Icons.mic),
      color: Colors.white,
    );
  }
}
