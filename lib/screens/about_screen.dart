import 'package:flutter/material.dart';
import '../utils/theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('About App', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // App Logo / Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.backgroundColor,
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(color: Colors.white, offset: Offset(-5, -5), blurRadius: 10),
                  BoxShadow(color: Colors.black12, offset: Offset(5, 5), blurRadius: 10),
                ],
              ),
              child: Image.asset('assets/tractor.png', width: 80),
            ),
            const SizedBox(height: 20),
            
            const Text(
              'CG Analyzer',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
            ),
            const SizedBox(height: 40),

            // Creators Section
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Created By:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor),
              ),
            ),
            const SizedBox(height: 10),
            _buildPersonCard('Jelan Alwan', Icons.engineering),
            _buildPersonCard('Asmaa Aly', Icons.engineering),
            _buildPersonCard('Hager Fathy', Icons.engineering),
            _buildPersonCard('Yousstina Isaac', Icons.engineering),
            
            const SizedBox(height: 30),

            // Supervisor Section
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Under the supervision of:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor),
              ),
            ),
            const SizedBox(height: 10),
            // Special styling for the Doctor
            _buildPersonCard('Dr. Elsaid Ramdan El-Ashry', Icons.school, isSupervisor: true),

            const SizedBox(height: 40),

            // Faculty Section
            const Divider(),
            const SizedBox(height: 20),
            const Icon(Icons.account_balance, size: 40, color: Colors.grey),
            const SizedBox(height: 10),
            const Text(
              'Faculty of Agriculture\nAgricultural Engineering Department',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // A helper widget to make the code cleaner
  Widget _buildPersonCard(String name, IconData icon, {bool isSupervisor = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.white, offset: Offset(-4, -4), blurRadius: 8),
          BoxShadow(color: Colors.black12, offset: Offset(4, 4), blurRadius: 8),
        ],
        // Give the supervisor a special border highlight
        border: isSupervisor ? Border.all(color: AppTheme.primaryColor.withOpacity(0.5), width: 2) : null,
      ),
      child: Row(
        children: [
          Icon(icon, color: isSupervisor ? AppTheme.primaryColor : Colors.grey.shade700, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontSize: 18, 
                fontWeight: isSupervisor ? FontWeight.bold : FontWeight.w600,
                color: isSupervisor ? AppTheme.primaryColor : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}