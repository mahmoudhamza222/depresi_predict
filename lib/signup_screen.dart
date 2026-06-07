import 'package:flutter/material.dart';

import 'doctor_dashboard_screen.dart';
import 'models.dart';
import 'patient_journey_screen.dart';
import 'ui.dart';

class SignUpScreen extends StatefulWidget {
  final UserRole initialRole;
  const SignUpScreen({super.key, this.initialRole = UserRole.patient});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late UserRole role;
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String? error;

  @override
  void initState() {
    super.initState();
    role = widget.initialRole;
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  void _createAccount() {
    final name = nameCtrl.text.trim();
    final email = emailCtrl.text.trim();
    final pass = passCtrl.text;

    if (name.isEmpty || !email.contains('@') || pass.length < 4) {
      setState(() => error = 'Enter name, a valid email, and a password (min 4 chars).');
      return;
    }

    final session = UserSession(email: email, role: role);

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => role == UserRole.patient
            ? PatientJourneyScreen(
          displayName: name,
          patientId: email, // ✅ أهم تعديل
        )
            : DoctorDashboardScreen(
          session: session,
          displayName: name,
        ),
      ),
          (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
  return Scaffold(
  resizeToAvoidBottomInset: true,
  body: SafeArea(
    child: Align(
  alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
  width: 520,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Create account',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                          ),
                          const Spacer(),
                          IconButton(
                            tooltip: 'Back',
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'UI-only signup. No backend or real authentication is used.',
                        style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                      ),
                      const SizedBox(height: 14),

                      Align(
                        alignment: Alignment.center,
                        child: PillTabs(
                          labels: const ['Patient', 'Doctor'],
                          index: role == UserRole.patient ? 0 : 1,
                          onChanged: (i) => setState(() =>
                          role = i == 0 ? UserRole.patient : UserRole.doctor),
                        ),
                      ),

                      const SizedBox(height: 16),
                      const Text('Full name',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: nameCtrl,
                        decoration: const InputDecoration(hintText: 'Your name'),
                      ),

                      const SizedBox(height: 12),
                      const Text('Email',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        decoration:
                        const InputDecoration(hintText: 'you@example.com'),
                      ),

                      const SizedBox(height: 12),
                      const Text('Password',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: passCtrl,
                        obscureText: true,
                        decoration:
                        const InputDecoration(hintText: '••••••••'),
                      ),

                      if (error != null) ...[
                        const SizedBox(height: 10),
                        Text(error!,
                            style:
                            const TextStyle(color: Colors.red, fontSize: 12)),
                      ],

                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: _createAccount,
                          child: const Text('Create account'),
                        ),
                      ),
                    ],
                  ),
                ),
                      ),
            ],
          ),
        ),
      ),
    ),
  ),
);
}
}