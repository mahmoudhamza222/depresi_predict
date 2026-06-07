import 'package:flutter/material.dart';
import 'auth_screen.dart';
import 'ui.dart';
import 'services/chat_service.dart';

class PatientJourneyScreen extends StatefulWidget {
  final String? displayName;
  final String patientId;

  const PatientJourneyScreen({
    super.key,
    this.displayName,
    required this.patientId,
  });

  @override
  State<PatientJourneyScreen> createState() => _PatientJourneyScreenState();
}

class _PatientJourneyScreenState extends State<PatientJourneyScreen> {
  final TextEditingController controller = TextEditingController();

  void sendMessage() {
    if (controller.text.trim().isEmpty) return;

    ChatService.sendMessage(
      patientId: widget.patientId,
      fromDoctor: false,
      text: controller.text,
    );

    setState(() {});
    controller.clear();
  }

  void _logout() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final userText = widget.displayName ?? "Patient";

    final messages = ChatService.getMessages(widget.patientId);

    return Scaffold(
      body: Column(
        children: [
          TopHeader(
            title: 'Chat with Doctor',
            userText: userText,
            roleText: 'Patient',
            onLogout: _logout,
          ),

          /// CHAT
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final msg = messages[i];
                final isDoctor = msg["fromDoctor"];

                return Align(
                  alignment:
                  isDoctor ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDoctor
                          ? Colors.grey.shade200
                          : Colors.deepPurple.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(msg["text"]),
                  ),
                );
              },
            ),
          ),

          /// INPUT
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration:
                    const InputDecoration(hintText: "Type message..."),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: sendMessage,
                  icon: const Icon(Icons.send),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}