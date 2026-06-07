import 'package:flutter/material.dart';
import 'models.dart';
import 'ui.dart';
import 'auth_screen.dart';
import 'services/chat_service.dart';

class PatientDetailScreen extends StatefulWidget {
  final PatientProfile patient;

  const PatientDetailScreen({super.key, required this.patient});

  @override
  State<PatientDetailScreen> createState() => _PatientDetailScreenState();
}

class _PatientDetailScreenState extends State<PatientDetailScreen> {
  final TextEditingController controller = TextEditingController();

  void sendMessage() {
    if (controller.text.trim().isEmpty) return;

    ChatService.sendMessage(
      patientId: widget.patient.id,
      fromDoctor: true,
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
    final p = widget.patient;

    final messages = ChatService.getMessages(p.id);

    return Scaffold(
      body: Column(
        children: [
          TopHeader(
            title: 'Patient Chat',
            userText: p.name,
            roleText: 'Doctor',
            onLogout: _logout,
          ),

          /// INFO
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Text(
                  p.name,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 10),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text("Age: ${p.age}"),
                ),
                const Spacer(),
                Text(
                  "${(p.predictedResponse * 100).toStringAsFixed(0)}%",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const Divider(),

          /// CHAT
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final msg = messages[i];
                final isDoctor = msg["fromDoctor"];

                return Align(
                  alignment: isDoctor
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDoctor
                          ? Colors.deepPurple.shade100
                          : Colors.grey.shade200,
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
                    const InputDecoration(hintText: "Send message..."),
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