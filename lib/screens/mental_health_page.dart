import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MentalHealthPage extends StatelessWidget {
  /// Opens a phone number or website. canLaunchUrl isn't used: on Android 11+ it returns
  /// false unless every scheme is declared in the manifest, so the links did nothing.
  static Future<void> _launchURL(BuildContext context, String url) async {
    var opened = false;
    try {
      opened = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Couldn\'t open $url. Please call or visit it yourself.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mental Health Help')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF500DD).withOpacity(0.05), Colors.white],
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
              onTap: () => _launchURL(context, 'tel:08000113'),
            ),
            _buildHelpCard(
              icon: Icons.local_hospital,
              title: '113 Zelfmoordpreventie',
              subtitle: 'https://www.113.nl',
              color: Colors.green,
              onTap: () => _launchURL(context, 'https://www.113.nl'),
            ),
            _buildHelpCard(
              icon: Icons.support_agent,
              title: 'Mental Health Support',
              subtitle: 'Contact your school counselor or GP',
              color: Color(0xFFF500DD),
              onTap: null, // information only, nothing to open
            ),
            _buildHelpCard(
              icon: Icons.link,
              title: 'Mental Health Week',
              subtitle: 'Learn more about Mental Health Week',
              color: Colors.purple,
              onTap: () => _launchURL(context, 'https://www.mentalhealthweek.nl'),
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
    required VoidCallback? onTap,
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
        trailing: onTap == null ? null : Icon(Icons.arrow_forward_ios, color: Colors.grey.shade400, size: 16),
        onTap: onTap,
      ),
    );
  }
}
