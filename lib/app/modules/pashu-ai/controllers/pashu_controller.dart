import 'dart:convert';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:cattle_app/app/core/constants/app_colors.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class ChatSession {
  final String id;
  final String title;
  final DateTime createdAt;
  final List<ChatMessage> messages;

  ChatSession({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.messages,
  });
}

class PashuController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  
  RxList<ChatMessage> currentMessages = <ChatMessage>[].obs;
  RxList<ChatSession> chatHistory = <ChatSession>[].obs;
  Rx<ChatSession?> currentSession = Rx<ChatSession?>(null);
  RxBool isTyping = false.obs;
  RxString error = ''.obs;

  // API Configuration
  static const String _apiKey = 'AIzaSyBFdVimwmelOh9nxZdRxpG-UNmC28Sa7Zw';
  static const String _apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent';

  final analyticsData = {
    'breed': 'Holstein Friesian',
    'age': '3 years 2 months',
    'weight': '580 kg',
    'health_score': '92%',
    'milk_production': '28 L/day',
    'confidence': '96%'
  };

  @override
  void onInit() {
    super.onInit();
    _loadMockChatHistory();
    startNewChat();
  }

  void _loadMockChatHistory() {
    chatHistory.addAll([
      ChatSession(
        id: '1',
        title: 'Cattle Breed Identification',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        messages: [
          ChatMessage(
            text: 'How can I identify Holstein cattle?',
            isUser: true,
            timestamp: DateTime.now().subtract(const Duration(days: 2)),
          ),
          ChatMessage(
            text: 'Holstein cattle are easily recognizable by their black and white markings. They are large dairy cattle with distinctive color patterns.',
            isUser: false,
            timestamp: DateTime.now().subtract(const Duration(days: 2)),
          ),
        ],
      ),
      ChatSession(
        id: '2',
        title: 'Milk Production Query',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        messages: [
          ChatMessage(
            text: 'What affects milk production in cattle?',
            isUser: true,
            timestamp: DateTime.now().subtract(const Duration(days: 1)),
          ),
          ChatMessage(
            text: 'Several factors affect milk production: nutrition, genetics, health status, environmental conditions, and proper milking practices.',
            isUser: false,
            timestamp: DateTime.now().subtract(const Duration(days: 1)),
          ),
        ],
      ),
    ]);
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // UPDATED: Send message with Google Gemini AI API integration
  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    final userMessage = ChatMessage(
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );
    
    currentMessages.add(userMessage);
    
    if (currentSession.value != null) {
      currentSession.value!.messages.add(userMessage);
    }

    messageController.clear();
    scrollToBottom();
    
    isTyping.value = true;
    error.value = '';
    
    // Call Google Gemini API
    _fetchGeminiResponse(text);
  }

  // NEW: Google Gemini API Integration
  Future<void> _fetchGeminiResponse(String userMessage) async {
    try {
      final response = await http.post(
        Uri.parse('$_apiUrl?key=$_apiKey'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {
                  "text": "you are an expert assistant in cattle breed detection farm and this is the query from the user: $userMessage, give only the required and appropriate and brief response. Do not answer if the question is not related to cattle, cattle breeds or farm."
                }
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        // Extract AI response from Gemini API response
        String aiResponseText = '';
        if (data['candidates'] != null && 
            data['candidates'].isNotEmpty &&
            data['candidates'][0]['content'] != null &&
            data['candidates'][0]['content']['parts'] != null &&
            data['candidates'][0]['content']['parts'].isNotEmpty) {
          
          aiResponseText = data['candidates'][0]['content']['parts'][0]['text'] ?? 'Sorry, I could not generate a response.';
        } else {
          aiResponseText = 'Sorry, I could not generate a response. Please try again.';
        }
        
        final botMessage = ChatMessage(
          text: aiResponseText,
          isUser: false,
          timestamp: DateTime.now(),
        );
        
        currentMessages.add(botMessage);
        
        if (currentSession.value != null) {
          currentSession.value!.messages.add(botMessage);
        }
        
      } else {
        // Handle API error
        _handleApiError(response.statusCode);
      }
      
    } catch (e) {
      // Handle network error
      print('Error calling Gemini API: $e');
      error.value = 'Network error. Please check your connection.';
      
      final errorMessage = ChatMessage(
        text: 'Sorry, I\'m having trouble connecting. Please try again later.',
        isUser: false,
        timestamp: DateTime.now(),
      );
      
      currentMessages.add(errorMessage);
      
      if (currentSession.value != null) {
        currentSession.value!.messages.add(errorMessage);
      }
    } finally {
      isTyping.value = false;
      scrollToBottom();
    }
  }

  // NEW: Handle API errors
  void _handleApiError(int statusCode) {
    String errorMessage;
    
    switch (statusCode) {
      case 400:
        errorMessage = 'Invalid request. Please try rephrasing your question.';
        break;
      case 401:
        errorMessage = 'Authentication failed. Please check API configuration.';
        break;
      case 403:
        errorMessage = 'Access denied. Please check API permissions.';
        break;
      case 429:
        errorMessage = 'Too many requests. Please wait a moment and try again.';
        break;
      case 500:
        errorMessage = 'Server error. Please try again later.';
        break;
      default:
        errorMessage = 'Something went wrong. Please try again.';
    }
    
    error.value = errorMessage;
    
    final errorResponse = ChatMessage(
      text: errorMessage,
      isUser: false,
      timestamp: DateTime.now(),
    );
    
    currentMessages.add(errorResponse);
    
    if (currentSession.value != null) {
      currentSession.value!.messages.add(errorResponse);
    }
  }

  void startNewChat() {
    final newSession = ChatSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'New Chat',
      createdAt: DateTime.now(),
      messages: [],
    );
    
    currentSession.value = newSession;
    currentMessages.clear();
    
    final welcomeMessage = ChatMessage(
      text: 'Hello! I\'m Pashu, your AI cattle management assistant powered by Google Gemini. How can I help you today?',
      isUser: false,
      timestamp: DateTime.now(),
    );
    
    currentMessages.add(welcomeMessage);
    newSession.messages.add(welcomeMessage);
    chatHistory.insert(0, newSession);
    
    scrollToBottom();
  }

  void loadChatSession(ChatSession session) {
    currentSession.value = session;
    currentMessages.assignAll(session.messages);
    Get.back();
    scrollToBottom();
  }

  void deleteChat(String sessionId) {
    chatHistory.removeWhere((session) => session.id == sessionId);
    
    if (currentSession.value?.id == sessionId) {
      startNewChat();
    }
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
