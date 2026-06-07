class ChatService {
  static final Map<String, List<Map<String, dynamic>>> _chats = {};

  static List<Map<String, dynamic>> getMessages(String patientId) {
    return _chats[patientId] ?? [];
  }

  static void sendMessage({
    required String patientId,
    required bool fromDoctor,
    required String text,
  }) {
    _chats.putIfAbsent(patientId, () => []);

    _chats[patientId]!.add({
      "fromDoctor": fromDoctor,
      "text": text,
      "time": DateTime.now(),
    });
  }
}