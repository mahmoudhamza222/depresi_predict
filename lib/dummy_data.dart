import 'models.dart';

class DummyData {
  static final doctorKpis = {
    'Total Patients': 24,
    'Active Treatment': 8,
    'Completed': 12,
    'Avg Response': '71.5%',
    'Pending': 3,
  };

  static final patients = <PatientProfile>[
  PatientProfile(
  id: 'P001',
  name: 'Ahmed Hassan',
  age: 28,

  neoFF1_q31: 3,
  neoFFI_933: 4,
  neoFFI_q37: 2,
  neoFFI_q43: 5,
  neoFF1_q46: 3,
  neoFFI_q51: 4,
  n_oddb_CN: 2,
  bdiPre: 24,

  rtmsProtocol: 'Standard',

  predictedResponse: 0.74, 
      latestAssessment: AssessmentState()
        ..depressionSeverity = 'Moderate'
        ..depressionDuration = '6 months to 2 years'
        ..medicationResponse = 'Partial response'
        ..sleepPattern = 'Frequent sleep disruptions'
        ..previousTreatments.addAll(['SSRIs/Antidepressants', 'Psychotherapy'])
        ..cognitiveDifficulties.addAll(['Difficulty concentrating']),
    ),
    PatientProfile(
  id: 'P002',
  name: 'Mona Ali',
  age: 35,

  neoFF1_q31: 2,
  neoFFI_933: 3,
  neoFFI_q37: 5,
  neoFFI_q43: 4,
  neoFF1_q46: 2,
  neoFFI_q51: 3,
  n_oddb_CN: 4,
  bdiPre: 32,

  rtmsProtocol: 'Accelerated',

  predictedResponse: 0.55,
      latestAssessment: AssessmentState()
        ..depressionSeverity = 'Severe'
        ..depressionDuration = '2 to 5 years'
        ..medicationResponse = 'Treatment-resistant (no response)'
        ..sleepPattern = 'Severe insomnia'
        ..previousTreatments.addAll(['SSRIs/Antidepressants', 'Combined treatment'])
        ..cognitiveDifficulties.addAll(['Memory problems', 'Difficulty making decisions']),
    ),
   PatientProfile(
  id: 'P003',
  name: 'Omar Mostafa',
  age: 24,

  neoFF1_q31: 4,
  neoFFI_933: 5,
  neoFFI_q37: 1,
  neoFFI_q43: 3,
  neoFF1_q46: 4,
  neoFFI_q51: 5,
  n_oddb_CN: 1,
  bdiPre: 12,

  rtmsProtocol: 'Standard',

  predictedResponse: 0.81,
      latestAssessment: AssessmentState()
        ..depressionSeverity = 'Mild'
        ..depressionDuration = 'Less than 6 months'
        ..medicationResponse = 'Never tried medication'
        ..sleepPattern = 'Sleep is generally good'
        ..previousTreatments.addAll(['Psychotherapy']),
    ),
  ];

  static final progress = <String, List<ProgressEntry>>{
    'ahmed@example.com': [
      ProgressEntry(
        date: DateTime(2026, 2, 1),
        title: 'Assessment submitted',
        note: 'Initial questionnaire completed.',
      ),
      ProgressEntry(
        date: DateTime(2026, 2, 6),
        title: 'Session 5 completed',
        note: 'Patient reports slightly improved sleep.',
      ),
      ProgressEntry(
        date: DateTime(2026, 2, 12),
        title: 'Mid-treatment check-in',
        note: 'Mood tracking stable; continue plan.',
      ),
    ],
    'mona@example.com': [
      ProgressEntry(
        date: DateTime(2026, 2, 3),
        title: 'Account created',
        note: 'Awaiting assessment completion.',
      ),
      ProgressEntry(
        date: DateTime(2026, 2, 10),
        title: 'Reminder sent',
        note: 'UI-only notification example.',
      ),
    ],
    'omar@example.com': [
      ProgressEntry(
        date: DateTime(2026, 1, 18),
        title: 'Treatment completed',
        note: 'Outcome recorded (UI-only).',
      ),
      ProgressEntry(
        date: DateTime(2026, 1, 25),
        title: 'Follow-up',
        note: 'Stable condition; maintain routine.',
      ),
    ],
  };
}