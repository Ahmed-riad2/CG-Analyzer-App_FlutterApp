import 'package:flutter/material.dart';
import '../services/cg_calculator.dart';
import '../services/storage_service.dart';
import '../models/calculation_entry.dart';
import '../utils/theme.dart';
import '../widgets/custom_textfield.dart'; 
import '../widgets/history_card.dart';
import 'about_screen.dart'; 

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _userName = 'Driver';
  String _resultText = "Xcg: - \nYcg: - \nZcg: -";
  List<CalculationEntry> _history = [];

  final _f2Controller = TextEditingController();
  final _f3Controller = TextEditingController();
  final _wbController = TextEditingController();
  final _wController = TextEditingController();
  final _trController = TextEditingController();
  final _f5Controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUserName();
    _loadHistory();
  }

  Future<void> _loadUserName() async {
    String? name = await StorageService.getUserName();
    if (name != null && mounted) {
      setState(() => _userName = name);
    }
  }

  Future<void> _loadHistory() async {
    final history = await StorageService.getHistory();
    if (mounted) {
      setState(() => _history = history);
    }
  }

  void _calculate() async {
    FocusScope.of(context).unfocus(); 

    try {
      double f2 = double.parse(_f2Controller.text);
      double f3 = double.parse(_f3Controller.text);
      double wb = double.parse(_wbController.text);
      double w = double.parse(_wController.text);
      double tr = double.parse(_trController.text);
      double f5 = double.parse(_f5Controller.text);

      if (w == 0) {
        _showError("Weight (W) cannot be zero.");
        return;
      }

      final results = CGCalculator.calculate(
        w: w, wb: wb, f2: f2, f3: f3, tr: tr, f5: f5,
      );

      final newEntry = CalculationEntry(
        date: DateTime.now(),
        weight: w,
        xcg: results['xcg']!,
        ycg: results['ycg']!,
        zcg: results['zcg']!,
      );
      await StorageService.saveCalculation(newEntry);

      setState(() {
        _resultText = "Xcg: ${results['xcg']!.toStringAsFixed(2)} m\n"
                      "Ycg: ${results['ycg']!.toStringAsFixed(2)} m\n"
                      "Zcg: ${results['zcg']!.toStringAsFixed(2)} m";
      });
      
      _loadHistory(); 
    } catch (e) {
      _showError("Please enter valid numbers in all fields.");
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.red));
  }

  @override
  void dispose() {
    _f2Controller.dispose();
    _f3Controller.dispose();
    _wbController.dispose();
    _wController.dispose();
    _trController.dispose();
    _f5Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('CG Analyzer', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hi, $_userName 👋', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              const Text('Alpha angle is locked at 20°.', style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.backgroundColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Colors.white, offset: Offset(-5, -5), blurRadius: 10),
                    BoxShadow(color: Colors.black12, offset: Offset(5, 5), blurRadius: 10),
                  ],
                ),
                child: Text(
                  _resultText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.primaryColor, height: 1.5),
                ),
              ),
              const SizedBox(height: 30),

              // UPDATED GRID: We passed 'unit: "kg"' or 'unit: "m"' to every input!
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.3,
                children: [
                  NeumorphicInput(controller: _f2Controller, label: "F2", hint: "Front Load", unit: "kg", userName: _userName, infoText: "This represents the Front Load Force acting on the vehicle's front axle."),
                  NeumorphicInput(controller: _f3Controller, label: "F3", hint: "Incline Load", unit: "kg", userName: _userName, infoText: "This is the force experienced when the vehicle is on the 20° incline."),
                  NeumorphicInput(controller: _wController, label: "W", hint: "Total Weight", unit: "kg", userName: _userName, infoText: "The total gross weight of the tractor."),
                  NeumorphicInput(controller: _wbController, label: "WB", hint: "Wheelbase", unit: "m", userName: _userName, infoText: "The exact distance between the centers of the front and rear wheels."),
                  NeumorphicInput(controller: _f5Controller, label: "F5", hint: "Side Load", unit: "kg", userName: _userName, infoText: "The right or left side load force used to determine the Z-axis center of gravity."),
                  NeumorphicInput(controller: _trController, label: "Tr", hint: "Track Width", unit: "m", userName: _userName, infoText: "The distance between the centerlines of the two wheels on the same axle."),
                ],
              ),
              
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: _calculate,
                  child: const Text('CALCULATE RESULTS', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
              const SizedBox(height: 40),

              if (_history.isNotEmpty) ...[
                const Text("Recent Calculations", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _history.length,
                  itemBuilder: (context, index) {
                    return HistoryCard(entry: _history[index]);
                  },
                ),
                const SizedBox(height: 40),
              ],
            ],
          ),
        ),
      ),
    );
  }
}