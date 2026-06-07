import 'package:flutter/material.dart';
import 'models.dart';
import 'patient_journey_screen.dart';
import 'doctor_dashboard_screen.dart';
import 'signup_screen.dart';
import 'ui.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  UserRole role = UserRole.patient;
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String? error;

  void _signIn() {
    final email = emailCtrl.text.trim();
    final pass = passCtrl.text;

    if (!email.contains('@') || pass.isEmpty) {
      setState(() => error = 'Enter a valid email + password.');
      return;
    }

    final session = UserSession(email: email, role: role);
    final displayName = email.split('@').first;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => role == UserRole.patient
            ? PatientJourneyScreen(
          displayName: displayName,
          patientId: session.email, // ✅ التعديل المهم
        )
            : DoctorDashboardScreen(
          session: session,
          displayName: displayName,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  resizeToAvoidBottomInset: true,
  body: SafeArea(
  child: SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
              const SizedBox(height: 10),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.purple,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.psychology_alt, color: Colors.white, size: 22),
              ),
              const SizedBox(height: 10),
              const Text(
                'Depressi Predict',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 2),
              const Text(
                'Treatment Response Prediction',
                style: TextStyle(color: AppColors.textMuted),
              ),
              const SizedBox(height: 18),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Welcome',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Sign in or create an account to access the Depressi Predict treatment prediction system',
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

                      const SizedBox(height: 14),
                      const Text(
                        'Email',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        decoration:
                        const InputDecoration(hintText: 'you@example.com'),
                      ),

                      const SizedBox(height: 12),
                      const Text(
                        'Password',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: passCtrl,
                        obscureText: true,
                        decoration:
                        const InputDecoration(hintText: '••••••••'),
                      ),

                      if (error != null) ...[
                        const SizedBox(height: 10),
                        Text(
                          error!,
                          style:
                          const TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ],

                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: _signIn,
                          child: const Text('Sign in'),
                        ),
                      ),

                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    SignUpScreen(initialRole: role),
                              ),
                            );
                          },
                          child: const Text("Don't have an account?"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
const SizedBox(height: 10),
const Text(
  'This is a demo application for educational purposes only.',
  style: TextStyle(
    fontSize: 11,
    color: AppColors.textMuted,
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