import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import '../../widgets/theme_toggle.dart';
import '../../theme/theme_provider.dart';

class ProfileScreen extends StatelessWidget {
  final ThemeProvider themeProvider;

  const ProfileScreen({super.key, required this.themeProvider});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          _buildProfileHeader(context),
          const SizedBox(height: 30),
          _buildUserInfo(context),
          const SizedBox(height: 30),
          _buildSettingsSection(context),
          const SizedBox(height: 20),
          _buildLogoutButton(context),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: FTheme.of(context).colors.primary,
              child: Icon(
                FIcons.user,
                size: 50,
                color: FTheme.of(context).colors.primaryForeground,
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: FTheme.of(context).colors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: FTheme.of(context).colors.background,
                    width: 2,
                  ),
                ),
                child: Icon(
                  FIcons.settings,
                  size: 16,
                  color: FTheme.of(context).colors.primaryForeground,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Profile',
          style: FTheme.of(
            context,
          ).typography.xl2.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildUserInfo(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: FTheme.of(context).colors.muted.withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: FTheme.of(context).colors.border),
      ),
      child: Column(
        children: [
          _buildInfoRow(
            context,
            icon: FIcons.user,
            label: 'Name',
            value: 'John Doe',
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            context,
            icon: FIcons.mail,
            label: 'Email',
            value: 'john.doe@example.com',
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            context,
            icon: FIcons.phone,
            label: 'Phone',
            value: '+1 (555) 123-4567',
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            context,
            icon: FIcons.mapPin,
            label: 'Location',
            value: 'San Francisco, CA',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: FTheme.of(context).colors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: FTheme.of(context).colors.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: FTheme.of(context).typography.xs.copyWith(
                  color: FTheme.of(context).colors.mutedForeground,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: FTheme.of(
                  context,
                ).typography.sm.copyWith(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        Icon(
          FIcons.chevronRight,
          size: 16,
          color: FTheme.of(context).colors.mutedForeground,
        ),
      ],
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Settings',
          style: FTheme.of(
            context,
          ).typography.lg.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: FTheme.of(context).colors.border),
          ),
          child: Column(
            children: [
              ThemeToggleListTile(themeProvider: themeProvider),
              _buildDivider(context),
              _buildProfileOption(
                context,
                icon: FIcons.bell,
                title: 'Notifications',
                subtitle: 'Manage your notification preferences',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Notifications settings')),
                  );
                },
              ),
              _buildDivider(context),
              _buildProfileOption(
                context,
                icon: FIcons.shield,
                title: 'Privacy & Security',
                subtitle: 'Control your privacy settings',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Privacy settings')),
                  );
                },
              ),
              _buildDivider(context),
              _buildProfileOption(
                context,
                icon: FIcons.info,
                title: 'Help & Support',
                subtitle: 'Get help and contact support',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Help & Support')),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      color: FTheme.of(context).colors.border,
      indent: 16,
      endIndent: 16,
    );
  }

  Widget _buildProfileOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: FTheme.of(context).colors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 20,
                color: FTheme.of(context).colors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: FTheme.of(
                      context,
                    ).typography.base.copyWith(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: FTheme.of(context).typography.sm.copyWith(
                      color: FTheme.of(context).colors.mutedForeground,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              FIcons.chevronRight,
              size: 16,
              color: FTheme.of(context).colors.mutedForeground,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FButton(
        style: FButtonStyle.outline(),
        onPress: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Logout'),
                content: const Text('Are you sure you want to logout?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Logged out successfully'),
                        ),
                      );
                    },
                    child: const Text('Logout'),
                  ),
                ],
              );
            },
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              FIcons.logOut,
              size: 16,
              color: FTheme.of(context).colors.destructive,
            ),
            const SizedBox(width: 8),
            Text(
              'Logout',
              style: TextStyle(
                color: FTheme.of(context).colors.destructive,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
