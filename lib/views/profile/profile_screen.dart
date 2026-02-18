import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_reader_app/controllers/auth_controller.dart';
import 'package:news_reader_app/controllers/theme_controller.dart';
import 'package:news_reader_app/utils/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get user from AuthController
    final user = AuthController.instance.auth.currentUser;
    final ThemeController themeController = Get.find();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 60,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      user?.email ?? "User Email",
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 20),
              _buildSectionTitle("Account Settings", context),
              _buildMenuItem(
                icon: Icons.person_outline,
                title: "Edit Profile",
                onTap: () {},
                context: context,
              ),
              _buildMenuItem(
                icon: Icons.notifications_none,
                title: "Notifications",
                onTap: () {},
                context: context,
              ),
              _buildMenuItem(
                icon: Icons.lock_outline,
                title: "Privacy & Security",
                onTap: () {},
                context: context,
              ),
              const SizedBox(height: 20),
              _buildSectionTitle("App Preferences", context),
              Obx(
                () => _buildMenuItem(
                  icon: themeController.isDarkMode.value
                      ? Icons.dark_mode
                      : Icons.dark_mode_outlined,
                  title: "Dark Mode",
                  trailing: Switch(
                    value: themeController.isDarkMode.value,
                    onChanged: (v) => themeController.toggleTheme(),
                    activeColor: AppColors.primary,
                  ),
                  onTap: () => themeController.toggleTheme(),
                  context: context,
                ),
              ),
              _buildMenuItem(
                icon: Icons.language,
                title: "Language",
                trailing: Text(
                  "English",
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
                ),
                onTap: () {},
                context: context,
              ),
              const SizedBox(height: 20),
              _buildSectionTitle("More", context),
              _buildMenuItem(
                icon: Icons.help_outline,
                title: "Help & Support",
                onTap: () {},
                context: context,
              ),
              _buildMenuItem(
                icon: Icons.info_outline,
                title: "About NewsHub",
                onTap: () {},
                context: context,
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ElevatedButton(
                  onPressed: () => AuthController.instance.logout(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error.withOpacity(0.1),
                    foregroundColor: AppColors.error,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.logout),
                      const SizedBox(width: 10),
                      Text(
                        "Logout",
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Text(
        title,
        style: GoogleFonts.outfit(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).textTheme.bodySmall?.color,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    Widget? trailing,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: AppColors.primary),
        title: Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).textTheme.bodyLarge?.color,
          ),
        ),
        trailing:
            trailing ??
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Theme.of(context).textTheme.bodySmall?.color,
            ),
      ),
    );
  }
}
