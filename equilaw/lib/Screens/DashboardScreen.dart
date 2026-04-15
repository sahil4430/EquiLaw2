import 'package:equilaw/Screens/AiChatScreen.dart';
import 'package:equilaw/Screens/CreateCaseScreen.dart';
import 'package:equilaw/Screens/CaseTrackingScreen.dart';
import 'package:equilaw/Screens/ChatScreen.dart';
import 'package:equilaw/Screens/ProfileScreen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Deep Slate
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        title: const Text(
          "EquiLaw",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome back, John 👋",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Here is an overview of your legal disputes.",
                style: TextStyle(
                  color: Color(0xFF94A3B8), // Soft Grey
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 32),

              // Overview Dashboard Cards
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      "Active Cases",
                      "2",
                      Icons.gavel_rounded,
                      const Color(0xFF6366F1), // Indigo
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      "Resolved",
                      "5",
                      Icons.check_circle_rounded,
                      const Color(0xFF38BDF8), // Light Blue
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              const Text(
                "Quick Actions",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              
              Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  _buildQuickActionButton(
                    context,
                    "Create Case",
                    Icons.add_rounded,
                    const Color(0xFF6366F1),
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CreateCaseScreen()),
                      );
                    },
                  ),
                  _buildQuickActionButton(
                    context,
                    "View Cases",
                    Icons.folder_rounded,
                    const Color(0xFF8B5CF6), // Violet
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CaseTrackingScreen()),
                      );
                    },
                  ),
                  _buildQuickActionButton(
                    context,
                    "Find Mediator",
                    Icons.chat_bubble_rounded,
                    const Color(0xFF10B981), // Emerald
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ChatScreen()),
                      );
                    },
                  ),
                  _buildQuickActionButton(
                    context,
                    "AI Assistant",
                    Icons.auto_awesome,
                    const Color(0xFF38BDF8), // Cyan
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AiChatScreen()),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 36),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Recent Cases",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CaseTrackingScreen()),
                      );
                    },
                    child: const Text(
                      "See All",
                      style: TextStyle(color: Color(0xFF6366F1), fontWeight: FontWeight.w600),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 8),

              _buildCaseListItem("Case #4902", "Breach of Contract", "Mediator Assigned"),
              const SizedBox(height: 12),
              _buildCaseListItem("Case #4811", "Property Dispute", "Negotiation", isCritical: true),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0F172A),
        selectedItemColor: const Color(0xFF6366F1),
        unselectedItemColor: const Color(0xFF64748B),
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.folder_copy_rounded), label: "Cases"),
          BottomNavigationBarItem(icon: Icon(Icons.forum_rounded), label: "Messages"),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Profile"),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String count, IconData icon, Color accentColor) {
    return Container(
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
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: accentColor, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            count,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(BuildContext context, String label, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(color: Color(0xFFE2E8F0), fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildCaseListItem(String caseNum, String title, String status, {bool isCritical = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B), // Card Surface
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.gavel_rounded, color: Color(0xFF6366F1)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  caseNum,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isCritical ? const Color(0xFFF43F5E).withOpacity(0.15) : const Color(0xFF6366F1).withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: isCritical ? const Color(0xFFF43F5E) : const Color(0xFF818CF8), // Rose or Light Indigo
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
    );
  }
}
