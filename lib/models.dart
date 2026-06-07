enum UserRole { patient, doctor }

class UserSession {
  final String email;
  final UserRole role;
  UserSession({required this.email, required this.role});
}

class AssessmentState {
  // radios
  String depressionSeverity = '';
  String depressionDuration = '';
  String medicationResponse = '';
  String sleepPattern = '';

  // checkboxes
  final Set<String> previousTreatments = {};
  final Set<String> cognitiveDifficulties = {};

  // dummy "result"
  double? predictedResponse; // 0..1
}

class PatientProfile {
  final String id;
  final String name;
  final int age;

  final double neoFF1_q31;
  final double neoFFI_933;
  final double neoFFI_q37;
  final double neoFFI_q43;
  final double neoFF1_q46;
  final double neoFFI_q51;
  final double n_oddb_CN;
  final double bdiPre;

  final String rtmsProtocol;

  final double predictedResponse;
  final AssessmentState? latestAssessment;

  const PatientProfile({
    required this.id,
    required this.name,
    required this.age,

    required this.neoFF1_q31,
    required this.neoFFI_933,
    required this.neoFFI_q37,
    required this.neoFFI_q43,
    required this.neoFF1_q46,
    required this.neoFFI_q51,
    required this.n_oddb_CN,
    required this.bdiPre,

    required this.rtmsProtocol,

    required this.predictedResponse,
    this.latestAssessment,
  });
}
class ProgressEntry {
  final DateTime date;
  final String title;
  final String note;

  const ProgressEntry({
    required this.date,
    required this.title,
    required this.note,
  });
}