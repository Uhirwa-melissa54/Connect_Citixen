import 'package:flutter/material.dart';
import 'package:citizen_connect/core/constants/app_colors.dart';
import 'package:citizen_connect/core/constants/app_strings.dart';
import 'package:citizen_connect/features/home/widgets/dashboard_tile.dart';
import 'package:citizen_connect/features/problems/screens/problems_dashboard_screen.dart';
import 'package:citizen_connect/features/shared/widgets/placeholder_screen.dart';

/// Main home screen with dashboard
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${AppStrings.welcome},',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            Text(
              'Citizen',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Implement notifications
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.appName,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.textOnPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your voice matters. Report issues, stay informed, and connect with your community leaders.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textOnPrimary.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Dashboard title
              Text(
                'Services',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              
              const SizedBox(height: 16),
              
              // Dashboard grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.1,
                children: [
                  DashboardTile(
                    icon: Icons.report_problem_outlined,
                    title: AppStrings.problems,
                    subtitle: 'Report & track issues',
                    color: AppColors.error,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ProblemsDashboardScreen(),
                        ),
                      );
                    },
                  ),
                  DashboardTile(
                    icon: Icons.gavel_outlined,
                    title: AppStrings.laws,
                    subtitle: 'Browse regulations',
                    color: AppColors.primary,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PlaceholderScreen(title: AppStrings.laws),
                        ),
                      );
                    },
                  ),
                  DashboardTile(
                    icon: Icons.campaign_outlined,
                    title: AppStrings.announcements,
                    subtitle: 'Latest updates',
                    color: AppColors.info,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PlaceholderScreen(title: AppStrings.announcements),
                        ),
                      );
                    },
                  ),
                  DashboardTile(
                    icon: Icons.people_outlined,
                    title: AppStrings.leaders,
                    subtitle: 'Contact officials',
                    color: AppColors.secondary,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PlaceholderScreen(title: AppStrings.leaders),
                        ),
                      );
                    },
                  ),
                  DashboardTile(
                    icon: Icons.forum_outlined,
                    title: AppStrings.communityUpdates,
                    subtitle: 'Community news',
                    color: AppColors.statusEscalated,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PlaceholderScreen(title: AppStrings.communityUpdates),
                        ),
                      );
                    },
                  ),
                  DashboardTile(
                    icon: Icons.person_outlined,
                    title: AppStrings.profile,
                    subtitle: 'Your account',
                    color: AppColors.textSecondary,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PlaceholderScreen(title: AppStrings.profile),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
