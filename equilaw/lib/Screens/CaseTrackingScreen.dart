import 'package:equilaw/Screens/CaseDetailsScreen.dart';
import 'package:flutter/material.dart';

class CaseTrackingScreen extends StatelessWidget {
  const CaseTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Deep Slate
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "My Cases",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _buildCaseCard(
              context,
              "Case #4902",
              "Breach of Contract",
              "Mediator Assigned",
              "Last updated: 2 hours ago",
              0.5,
            ),
            const SizedBox(height: 16),
            _buildCaseCard(
              context,
              "Case #4811",
              "Property Dispute",
              "Negotiation",
              "Last updated: 1 day ago",
              0.75,
              isCritical: true,
            ),
            const SizedBox(height: 16),
            _buildCaseCard(
              context,
              "Case #4100",
              "Employment Dispute",
              "Resolution Reached",
              "Last updated: 2 weeks ago",
              1.0,
              isResolved: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCaseCard(BuildContext context, String id, String title, String status, String date, double progress, {bool isCritical = false, bool isResolved = false}) {
    Color statusColor;
    if (isResolved) {
      statusColor = const Color(0xFF10B981); // Emerald
    } else if (isCritical) {
      statusColor = const Color(0xFFF43F5E); // Rose
    } else {
      statusColor = const Color(0xFF6366F1); // Indigo
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CaseDetailsScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B), // Card Surface
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  id,
                  style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13, fontWeight: FontWeight.w500),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            
            // Progress Bar
            LinearProgressIndicator(
              value: progress,
              backgroundColor: const Color(0xFF0F172A),
              valueColor: AlwaysStoppedAnimation<Color>(statusColor),
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  date,
                  style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF94A3B8), size: 16),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
