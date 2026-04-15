import 'package:equilaw/Screens/DashboardScreen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Deep Slate
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              /// Logo
              Center(
                child: Column(
                  children: [
                    Container(
                     padding: const EdgeInsets.all(12),
                     decoration: const BoxDecoration(
                       shape: BoxShape.circle,
                       color: Color(0xFF1E293B),
                     ),
                     child: const Icon(Icons.gavel_rounded, size: 32, color: Color(0xFF6366F1)),
                   ),
                    const SizedBox(height: 12),
                    const Text(
                      "EquiLaw",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              /// Tabs
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B), // Card Surface
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TabBar(
                  controller: _tabController,
                  labelColor: Colors.white,
                  unselectedLabelColor: const Color(0xFF94A3B8), // Soft Grey
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0xFF6366F1), // Indigo
                  ),
                  dividerColor: Colors.transparent,
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelStyle: const TextStyle(fontWeight: FontWeight.w600),
                  tabs: const [
                    Tab(text: "Sign in"),
                    Tab(text: "Sign up"),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              /// Email Field
              const Text("E-mail Address or Phone", style: TextStyle(color: Color(0xFFE2E8F0), fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              _buildTextField("Enter email or phone"),

              const SizedBox(height: 24),

              /// Password Field
              const Text("Password", style: TextStyle(color: Color(0xFFE2E8F0), fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              _buildTextField("Enter your password", isPassword: true),

              const SizedBox(height: 32),

              /// Login Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6366F1), // Indigo
                    foregroundColor: Colors.white,
                    elevation: 8,
                    shadowColor: const Color(0xFF6366F1).withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const DashboardScreen()),
                    );
                  },
                  child: const Text(
                    "Sign In",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// Forgot Password
              Align(
                alignment: Alignment.center, // Center looks better in modern design
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w500),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// Divider
              Row(
                children: [
                  Expanded(child: Divider(color: const Color(0xFF334155))),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text("Or continue with", style: TextStyle(color: Color(0xFF94A3B8))),
                  ),
                  Expanded(child: Divider(color: const Color(0xFF334155))),
                ],
              ),

              const SizedBox(height: 24),

              /// Social Buttons
              Row(
                children: [
                  Expanded(child: _socialButton("Google")),
                  const SizedBox(width: 16),
                  Expanded(child: _socialButton("Apple")), 
                ],
              ),

              const SizedBox(height: 40),

              /// Bottom Text
              Center(
                child: RichText(
                  text: const TextSpan(
                    text: "Don’t have an account? ",
                    style: TextStyle(color: Color(0xFF94A3B8)),
                    children: [
                      TextSpan(
                        text: "Sign up",
                        style: TextStyle(color: Color(0xFF6366F1), fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF64748B)),
        filled: true,
        fillColor: const Color(0xFF1E293B), // Card Surface (Lighter Slate)
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF6366F1), width: 1.5),
        ),
      ),
    );
  }

  Widget _socialButton(String text) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B), // Card Surface
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
