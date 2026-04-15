import 'package:equilaw/Screens/ChatScreen.dart';
import 'package:flutter/material.dart';

class CaseDetailsScreen extends StatelessWidget {
  const CaseDetailsScreen({super.key});
  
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
          "Case Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline_rounded, color: Colors.white),
            onPressed: () {},
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Breach of Contract",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Case #4902",
                style: TextStyle(
                  color: Color(0xFF94A3B8), // Soft Grey
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 40),

              // Status Timeline
              const Text(
                "Case Timeline",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              
              _buildTimelineItem("Case Submitted", "Oct 12, 2023", isCompleted: true),
              _buildTimelineItem("Mediator Assigned", "Oct 14, 2023", isCompleted: true),
              _buildTimelineItem("Negotiation", "In Progress", isActive: true),
              _buildTimelineItem("Resolution", "Pending", isLast: true),

              const SizedBox(height: 40),

              // Parties Involved
              const Text(
                "Parties Involved",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildPartyCard("You (Applicant)", "John Doe", isApplicant: true),
              const SizedBox(height: 12),
              _buildPartyCard("Opponent", "Jane Smith"),
              const SizedBox(height: 12),
              _buildPartyCard("Mediator", "Robert Law, Esq.", isMediator: true),

              const SizedBox(height: 40),

              // Documents
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Documents",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Upload New", style: TextStyle(color: Color(0xFF6366F1), fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _buildDocumentItem("Contract_Agreement.pdf", "1.2 MB"),
              const SizedBox(height: 12),
              _buildDocumentItem("Evidence_Photos.zip", "4.5 MB"),

              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ChatScreen()),
                    );
                  },
                  icon: const Icon(Icons.chat_bubble_rounded, size: 20),
                  label: const Text(
                    "Chat with Mediator",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineItem(String title, String subtitle, {bool isCompleted = false, bool isActive = false, bool isLast = false}) {
    Color indicatorColor = isActive ? const Color(0xFF6366F1) : (isCompleted ? const Color(0xFF10B981) : const Color(0xFF334155));
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted || isActive ? indicatorColor.withOpacity(0.2) : Colors.transparent,
                border: Border.all(
                  color: indicatorColor,
                  width: 2,
                ),
              ),
              child: isCompleted ? Icon(Icons.check_rounded, size: 14, color: indicatorColor) : 
                     (isActive ? Center(child: Container(width: 8, height: 8, decoration: BoxDecoration(color: indicatorColor, shape: BoxShape.circle))) : null),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isCompleted ? const Color(0xFF10B981) : const Color(0xFF334155),
              )
          ],
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: isActive ? Colors.white : (isCompleted ? const Color(0xFFE2E8F0) : const Color(0xFF64748B)),
                fontSize: 16,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 24), // Spacing for next item aligning with the line
          ],
        )
      ],
    );
  }

  Widget _buildPartyCard(String role, String name, {bool isApplicant = false, bool isMediator = false}) {
    IconData iconData = Icons.person_rounded;
    Color iconColor = const Color(0xFF6366F1);
    
    if (isMediator) {
      iconData = Icons.gavel_rounded;
      iconColor = const Color(0xFF10B981);
    } else if (!isApplicant) {
      iconColor = const Color(0xFFF43F5E);
    }
    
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
              color: iconColor.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(iconData, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  role,
                  style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          if (isMediator)
             Container(
               padding: const EdgeInsets.all(8),
               decoration: BoxDecoration(
                 color: const Color(0xFF6366F1).withOpacity(0.1),
                 shape: BoxShape.circle,
               ),
               child: const Icon(Icons.chat_bubble_rounded, color: Color(0xFF6366F1), size: 20),
             ),
        ],
      ),
    );
  }
  Widget _buildDocumentItem(String filename, String size) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B), // Card Surface
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF38BDF8).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.insert_drive_file_rounded, color: Color(0xFF38BDF8), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  filename,
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  size,
                  style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
                ),
              ],
            ),
          ),
          const Icon(Icons.download_rounded, color: Color(0xFF64748B)),
        ],
      ),
    );
  }
}