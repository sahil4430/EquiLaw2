import 'package:flutter/material.dart';
// import 'package:dotted_border/dotted_border.dart';

class CreateCaseScreen extends StatefulWidget {
  const CreateCaseScreen({super.key});

  @override
  State<CreateCaseScreen> createState() => _CreateCaseScreenState();
}

class _CreateCaseScreenState extends State<CreateCaseScreen> {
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
          "Create Case",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Submit a Dispute",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Please provide detailed information about the dispute to help us assign the best mediator.",
                style: TextStyle(
                  color: Color(0xFF94A3B8), // Soft Grey
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),

              _buildInputLabel("Case Title"),
              _buildTextInput("e.g. Property Boundary Dispute"),
              const SizedBox(height: 24),

              _buildInputLabel("Description of Dispute"),
              _buildTextInput("Describe what happened...", maxLines: 4),
              const SizedBox(height: 24),

              _buildInputLabel("Opponent Details (Name / Contact)"),
              _buildTextInput("e.g. John Doe, +1 234 567 890"),
              const SizedBox(height: 24),

              _buildInputLabel("Upload Documents"),
              _buildUploadBox(),
              const SizedBox(height: 48),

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
                    // Submit case logically here, for now pop back with message
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Case Submitted Successfully!'),
                        backgroundColor: const Color(0xFF10B981),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Submit Case",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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

  Widget _buildInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFFE2E8F0),
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildTextInput(String hint, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF64748B)),
        filled: true,
        fillColor: const Color(0xFF1E293B), // Card Surface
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

  Widget _buildUploadBox() {
    return Container(
       width: double.infinity,
       padding: const EdgeInsets.symmetric(vertical: 32),
       decoration: BoxDecoration(
         color: const Color(0xFF6366F1).withOpacity(0.05),
         borderRadius: BorderRadius.circular(16),
         border: Border.all(
           color: const Color(0xFF6366F1).withOpacity(0.3),
           width: 1.5,
         ),
       ),
       child: Column(
         children: [
           Container(
             padding: const EdgeInsets.all(12),
             decoration: BoxDecoration(
               color: const Color(0xFF6366F1).withOpacity(0.1),
               shape: BoxShape.circle,
             ),
             child: const Icon(Icons.cloud_upload_rounded, color: Color(0xFF6366F1), size: 32),
           ),
           const SizedBox(height: 16),
           const Text(
             "Tap to upload or drag & drop",
             style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
           ),
           const SizedBox(height: 4),
           const Text(
             "PDF, DOCX, JPG or PNG (max. 10MB)",
             style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
           ),
         ],
       ),
    );
  }
}
