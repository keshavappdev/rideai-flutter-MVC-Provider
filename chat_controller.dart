import 'package:flutter/material.dart';
import '../models/chat_message_model.dart';
import '../services/ai_assistant_service.dart';

class ChatController extends ChangeNotifier {
  final List<ChatMessageModel> _messages = [];
  bool _isAiTyping = false;

  List<ChatMessageModel> get messages => _messages;
  bool get isAiTyping => _isAiTyping;

  final List<String> suggestedPrompts = [
    'Which ride should I choose?',
    'How much did I spend?',
    'Why was my last ride expensive?',
    'Show my frequent destinations',
    'Analyze my rides',
  ];

  ChatController() {
    _messages.add(
      ChatMessageModel(
        id: 'welcome',
        text: "Hi! 👋 I'm your RideAI Trip Assistant. Ask me about your rides, spending, or get recommendations!",
        sender: MessageSender.ai,
        timestamp: DateTime.now(),
      ),
    );
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    _messages.add(ChatMessageModel(
      id: 'u_${DateTime.now().millisecondsSinceEpoch}',
      text: text.trim(),
      sender: MessageSender.user,
      timestamp: DateTime.now(),
    ));
    notifyListeners();

    _isAiTyping = true;
    notifyListeners();

    final response = await AIAssistantService.generateResponse(text);

    _isAiTyping = false;
    _messages.add(ChatMessageModel(
      id: 'a_${DateTime.now().millisecondsSinceEpoch}',
      text: response,
      sender: MessageSender.ai,
      timestamp: DateTime.now(),
    ));
    notifyListeners();
  }

  void clearChat() {
    _messages.clear();
    _messages.add(
      ChatMessageModel(
        id: 'welcome',
        text: "Chat cleared! Ask me anything about your rides. 🚗",
        sender: MessageSender.ai,
        timestamp: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}