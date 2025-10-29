import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool useCelsius = true;
  bool notificationsEnabled = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "Settings",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF74ABE2), Color(0xFF5563DE)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
          children: [
            _buildSettingCard(
              icon: Icons.thermostat,
              title: "Temperature Unit",
              subtitle: useCelsius ? "Celsius (°C)" : "Fahrenheit (°F)",
              trailing: Switch(
                value: useCelsius,
                onChanged: (v) => setState(() => useCelsius = v),
                activeThumbColor: Colors.white,
                inactiveThumbColor: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 16),
            _buildSettingCard(
              icon: Icons.notifications_active,
              title: "Weather Alerts",
              subtitle: notificationsEnabled
                  ? "Enabled for your locations"
                  : "Disabled",
              trailing: Switch(
                value: notificationsEnabled,
                onChanged: (v) => setState(() => notificationsEnabled = v),
                activeThumbColor: Colors.white,
                inactiveThumbColor: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 16),
            _buildSettingCard(
              icon: Icons.dark_mode,
              title: "Dark Mode",
              subtitle: darkMode
                  ? "Enabled for night display"
                  : "Disabled (Light Mode)",
              trailing: Switch(
                value: darkMode,
                onChanged: (v) => setState(() => darkMode = v),
                activeThumbColor: Colors.white,
                inactiveThumbColor: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.2),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              icon: const Icon(Icons.restore, color: Colors.white),
              label: Text(
                "Reset to Defaults",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onPressed: () {
                setState(() {
                  useCelsius = true;
                  notificationsEnabled = true;
                  darkMode = false;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Settings restored to default values."),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
