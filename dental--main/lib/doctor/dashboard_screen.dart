import 'package:flutter/material.dart';
import 'doctor_colors.dart';

import 'add_patient_screen.dart';
import 'records_screen.dart';
import 'reports_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DC.bg,
      body: Container(
        decoration: const BoxDecoration(gradient: DC.bgGrad),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: DC.green))
            : SafeArea(
                child: Column(
                  children: [
                    _buildHeader(context),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                        physics: const BouncingScrollPhysics(),
                        children: [
                          _buildStatsRow(),
                          const SizedBox(height: 20),
                          _buildQuickActions(context),
                          const SizedBox(height: 20),
                          _buildTodaySchedule(),
                          const SizedBox(height: 20),
                          _buildPendingRequests(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Good morning,', style: TextStyle(fontSize: 12, color: DC.textSub)),
              SizedBox(height: 2),
              Text('Dr. Sadik Bessou',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: DC.text)),
            ],
          ),
          const Spacer(),
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: DC.card,
                  shape: BoxShape.circle,
                  border: Border.all(color: DC.border),
                ),
                child: IconButton(
                  icon: const Icon(Icons.notifications_outlined, color: DC.green),
                  onPressed: () => _showNotifications(context),
                ),
              ),
              Positioned(
                right: 8, top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(color: DC.danger, shape: BoxShape.circle),
                  constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                  child: const Text('3',
                      style: TextStyle(color: Colors.white, fontSize: 8), textAlign: TextAlign.center),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: DC.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('Notifications',
                    style: TextStyle(color: DC.text, fontSize: 18, fontWeight: FontWeight.bold)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: DC.greenGlow,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: DC.border),
                  ),
                  child: const Text('3 new', style: TextStyle(color: DC.green, fontSize: 11)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _notifTile(Icons.person_add, 'New patient registered', 'Amira Benali joined • 5m ago', DC.green),
            _notifTile(Icons.medical_services, 'Record updated', 'Sara Meziane\'s X-Ray uploaded', DC.info),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _notifTile(IconData icon, String title, String sub, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: DC.cardDecoration,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: DC.text, fontWeight: FontWeight.w600, fontSize: 13)),
                Text(sub, style: const TextStyle(color: DC.textSub, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _statCard('128', 'Total Patients', Icons.people_outline, DC.green),
        const SizedBox(width: 12),
        _statCard('12', 'Today Visits', Icons.calendar_today_outlined, DC.info),
        const SizedBox(width: 12),
        _statCard('5', 'Pending', Icons.pending_actions_outlined, DC.warning),
      ],
    );
  }

  Widget _statCard(String val, String label, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: DC.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 10),
            Text(val, style: const TextStyle(color: DC.text, fontSize: 20, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: DC.textSub, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick Actions',
            style: TextStyle(color: DC.text, fontWeight: FontWeight.bold, fontSize: 15)),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _actionBtn(Icons.person_add_rounded, 'Add Patient', DC.green, () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AddPatientScreen()));
            }),
            _actionBtn(Icons.assignment_rounded, 'Records', DC.info, () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RecordsScreen()));
            }),
            _actionBtn(Icons.bar_chart_rounded, 'Reports', DC.danger, () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ReportsScreen()));
            }),
          ],
        ),
      ],
    );
  }

  Widget _actionBtn(IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56, height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: DC.textSub, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildTodaySchedule() {
    final apts = [
      {'name': 'Amira Benali', 'time': '09:30', 'type': 'Cleaning', 'color': DC.green},
      {'name': 'Youssef Khaldi', 'time': '11:00', 'type': 'Root Canal', 'color': DC.warning},
      {'name': 'Sara Meziane', 'time': '14:00', 'type': 'Extraction', 'color': DC.info},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text("Today's Schedule",
                style: TextStyle(color: DC.text, fontWeight: FontWeight.bold, fontSize: 15)),
            const Spacer(),
            Text('${apts.length} apts', style: const TextStyle(color: DC.textSub, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 12),
        ...apts.map((a) => _aptCard(
            a['name'] as String,
            a['time'] as String,
            a['type'] as String,
            a['color'] as Color)),
      ],
    );
  }

  Widget _aptCard(String name, String time, String type, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: DC.cardDecoration,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Text(time,
                style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
          ),
          const SizedBox(width: 14),
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withOpacity(0.1),
            child: Text(name[0],
                style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(color: DC.text, fontWeight: FontWeight.w600)),
                Text(type,
                    style: const TextStyle(color: DC.textSub, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: DC.textMuted, size: 18),
        ],
      ),
    );
  }

  Widget _buildPendingRequests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Pending Requests',
            style: TextStyle(color: DC.text, fontWeight: FontWeight.bold, fontSize: 15)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: DC.warning.withOpacity(0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: DC.warning.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.pending_actions_rounded, color: DC.warning),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('3 appointment requests waiting',
                        style: TextStyle(color: DC.text, fontWeight: FontWeight.w600)),
                    Text('Tap Requests tab to review',
                        style: TextStyle(color: DC.textSub, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, color: DC.warning, size: 14),
            ],
          ),
        ),
      ],
    );
  }
}