import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MentalHealthPage extends StatelessWidget {
  static Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch $url';
      }
    } catch (e) {
      // Optionally show a snackbar or dialog
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mental Health Help')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E88E5).withOpacity(0.05), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            _buildHelpCard(
              icon: Icons.phone,
              title: 'Suicide Prevention Hotline',
              subtitle: '0800-0113 (Netherlands)',
              color: Colors.red,
              onTap: () => _launchURL('tel:08000113'),
            ),
            _buildHelpCard(
              icon: Icons.local_hospital,
              title: '113 Zelfmoordpreventie',
              subtitle: 'https://www.113.nl',
              color: Colors.green,
              onTap: () => _launchURL('https://www.113.nl'),
            ),
            _buildHelpCard(
              icon: Icons.support_agent,
              title: 'Mental Health Support',
              subtitle: 'Contact your school counselor or GP',
              color: Color(0xFF1E88E5),
              onTap: () {},
            ),
            _buildHelpCard(
              icon: Icons.link,
              title: 'Mental Health Week',
              subtitle: 'Learn more about Mental Health Week',
              color: Colors.purple,
              onTap: () => _launchURL('https://www.mentalhealthweek.nl'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 6,
      margin: EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey.shade400, size: 16),
        onTap: onTap,
      ),
    );
  }
}
