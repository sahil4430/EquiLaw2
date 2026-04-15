import 'package:equilaw/Screens/LoginScreen.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
          "Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              
              // Avatar
              Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B), // Card Surface
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.3), width: 3),
                    ),
                    child: const Icon(Icons.person_rounded, size: 50, color: Color(0xFF94A3B8)),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFF6366F1), // Indigo Accent
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.camera_alt_rounded, size: 16, color: Colors.white),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 16),
              
              const Text(
                "John Doe",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "john.doe@example.com",
                style: TextStyle(
                  color: Color(0xFF94A3B8), // Soft Grey
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 40),

              _buildSettingsGroup(
                context,
                "Account Settings",
                [
                  _buildSettingsItem(Icons.person_outline_rounded, "Personal Information"),
                  _buildSettingsItem(Icons.security_rounded, "Security & Password"),
                  _buildSettingsItem(Icons.notifications_outlined, "Notifications"),
                ],
              ),

              const SizedBox(height: 24),

              _buildSettingsGroup(
                context,
                "Legal & Cases",
                [
                  _buildSettingsItem(Icons.history_rounded, "Case History"),
                  _buildSettingsItem(Icons.folder_open_rounded, "Saved Documents"),
                  _buildSettingsItem(Icons.account_balance_rounded, "Payment Methods"),
                ],
              ),

              const SizedBox(height: 24),

              _buildSettingsGroup(
                context,
                "Support",
                [
                  _buildSettingsItem(Icons.help_outline_rounded, "Help Center & FAQ"),
                  _buildSettingsItem(Icons.article_outlined, "Terms & Privacy Policy"),
                ],
              ),

              const SizedBox(height: 40),

              // Logout Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFF43F5E), // Rose red for logout
                    side: BorderSide(color: const Color(0xFFF43F5E).withOpacity(0.5), width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    // Navigate to Login and clear stack
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                      (Route<dynamic> route) => false,
                    );
                  },
                  child: const Text(
                    "Log Out",
                    style: TextStyle(color: Color(0xFFF43F5E), fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(BuildContext context, String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.1,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B), // Card Surface
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: items,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsItem(IconData icon, String title) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFF6366F1).withOpacity(0.1), // Indigo tint
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF818CF8), size: 22), // Light Indigo
      ),
      title: Text(
        title,
        style: const TextStyle(color: Color(0xFFE2E8F0), fontSize: 15, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF64748B), size: 16),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      onTap: () {},
    );
  }
}
