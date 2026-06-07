import 'dart:io';

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'dummy_data.dart';
import 'models.dart';
import 'patient_detail_screen.dart';
import 'ui.dart';
import 'auth_screen.dart';

class DoctorDashboardScreen extends StatefulWidget {
  final UserSession session;
  final String? displayName;

  const DoctorDashboardScreen({
    super.key,
    required this.session,
    this.displayName,
  });

  @override
  State<DoctorDashboardScreen> createState() =>
      _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends State<DoctorDashboardScreen> {
  int tab = 0;
  String query = '';

  void _logout() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final userText = widget.displayName?.trim().isNotEmpty == true
        ? widget.displayName!
        : widget.session.email.split('@').first;

    return Scaffold(
      body: Column(
        children: [
          TopHeader(
            title: 'Doctor Profile',
            userText: userText,
            roleText: 'Doctor',
            onLogout: _logout,
          ),

          Expanded(
            child: PageShell(
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  /// 🔥 Tabs
                  PillTabs(
                    labels: const ['Patients', 'Batch Predict'],
                    index: tab,
                    onChanged: (i) => setState(() => tab = i),
                  ),

                  const SizedBox(height: 12),

                  Expanded(
                    child: tab == 0
                        ? Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Patients",
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 12),

                        TextField(
                          onChanged: (v) =>
                              setState(() => query = v),
                          decoration: const InputDecoration(
                            hintText: 'Search patient...',
                            prefixIcon: Icon(Icons.search),
                          ),
                        ),

                        const SizedBox(height: 12),

                        Expanded(
                          child: _PatientsList(query: query),
                        ),
                      ],
                    )
                        : const _BatchPredictTab(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PatientsList extends StatelessWidget {
  final String query;

  const _PatientsList({required this.query});

  @override
  Widget build(BuildContext context) {
    final q = query.toLowerCase();

    final data = DummyData.patients.where((p) {
      if (q.isEmpty) return true;
      return p.name.toLowerCase().contains(q);
    }).toList();

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.separated(
        itemCount: data.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final p = data[i];

          return ListTile(
            title: Text(
              p.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("ID: ${p.id}"),
Text("Age: ${p.age}"),
                if (p.latestAssessment != null)
                  Text(
                      "Severity: ${p.latestAssessment!.depressionSeverity}"),
              ],
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${(p.predictedResponse * 100).toStringAsFixed(0)}%",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const Text("Response"),
              ],
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      PatientDetailScreen(patient: p),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// 🔥 FULL Batch Predict (زي القديم)
class _BatchPredictTab extends StatefulWidget {
  const _BatchPredictTab();

  @override
  State<_BatchPredictTab> createState() => _BatchPredictTabState();
}

class _BatchPredictTabState extends State<_BatchPredictTab> {
  List<List<dynamic>> csvData = []; 
 final List<PatientProfile> manualPatients = [];

  Future<void> pickCSV() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );

    if (result != null) {
      final file = File(result.files.single.path!);
      final content = await file.readAsString();
      final rows = const CsvToListConverter().convert(content);

      setState(() {
        csvData = rows;
      }); 
    }
  }
Future<void> uploadSinglePatient() async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['csv'],
  );

  if (result != null) {
    final file = File(result.files.single.path!);
    final content = await file.readAsString();

    final rows = const CsvToListConverter().convert(content);

    if (rows.isNotEmpty) {
      setState(() {
        csvData = [rows.first];
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Patient uploaded successfully"),
        ),
      );
    }
  }
}
  Future<void> exportCSV() async {
    if (csvData.isEmpty) return;

    final directory = await getApplicationDocumentsDirectory();
    final path = "${directory.path}/result.csv";

    final file = File(path);
    final csv = const ListToCsvConverter().convert(csvData);

    await file.writeAsString(csv);

    await Share.shareXFiles([XFile(path)]);
  } 
  void addPatientDialog() {
 final nameController = TextEditingController();
final idController = TextEditingController();
final ageController = TextEditingController();
final q31Controller = TextEditingController();
final q933Controller = TextEditingController();
final q37Controller = TextEditingController();
final q43Controller = TextEditingController();
final q46Controller = TextEditingController();
final q51Controller = TextEditingController();
final oddbController = TextEditingController();
final bdiController = TextEditingController();
final rtmsController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Add Patient"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
  controller: idController,
  decoration: const InputDecoration(
    labelText: "Patient ID",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: ageController,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "Age",
  ),
),

const SizedBox(height: 10),
TextField(
  controller: q31Controller,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "neoFF1_q31",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: q933Controller,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "neoFFI_933",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: q37Controller,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "neoFFI_q37",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: q43Controller,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "neoFFI_q43",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: q46Controller,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "neoFF1_q46",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: q51Controller,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "neoFFI_q51",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: oddbController,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "n_oddb_CN",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: bdiController,
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: "BDI_pre",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: rtmsController,
  decoration: const InputDecoration(
    labelText: "rTMS Protocol",
  ),
),

const SizedBox(height: 10),


            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                manualPatients.add(
        PatientProfile(
  id: idController.text,
  name: nameController.text,
  age: int.tryParse(ageController.text) ?? 0,

  neoFF1_q31: double.tryParse(q31Controller.text) ?? 0,
  neoFFI_933: double.tryParse(q933Controller.text) ?? 0,
  neoFFI_q37: double.tryParse(q37Controller.text) ?? 0,
  neoFFI_q43: double.tryParse(q43Controller.text) ?? 0,
  neoFF1_q46: double.tryParse(q46Controller.text) ?? 0,
  neoFFI_q51: double.tryParse(q51Controller.text) ?? 0,
  n_oddb_CN: double.tryParse(oddbController.text) ?? 0,
  bdiPre: double.tryParse(bdiController.text) ?? 0,

  rtmsProtocol: rtmsController.text,

  predictedResponse: 0.0,
  latestAssessment: null,
),
                );
              });

              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      );
    },
  );
}

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
   Wrap(
  spacing: 10,
  runSpacing: 10,
  children: [
    ElevatedButton(
      onPressed: pickCSV,
      child: const Text("Upload CSV"),
    ),

    ElevatedButton(
      onPressed: addPatientDialog,
      child: const Text("Upload Patient"),
    ),

    ElevatedButton(
      onPressed: exportCSV,
      child: const Text("Export Results"),
    ),
  ],
),

        const SizedBox(height: 10),

      Expanded(
  child: ListView(
    children: [
      ...manualPatients.map(
        (p) => ListTile(
          leading: const Icon(Icons.person),
          title: Text(p.name),
         subtitle: Text(
  "Age: ${p.age} | BDI: ${p.bdiPre}",
),
        ),
      ),

      ...csvData.map(
        (row) => ListTile(
          title: Text(row.toString()),
        ),
      ),
    ],
  ),
),
      ],
    );
  }
}