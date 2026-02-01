import 'package:flutter/material.dart';
import 'package:citizen_connect/core/constants/app_colors.dart';
import 'package:citizen_connect/core/constants/app_strings.dart';
import 'package:citizen_connect/core/utils/problems_data_service.dart';
import 'package:citizen_connect/features/problems/widgets/status_card.dart';
import 'package:citizen_connect/features/problems/screens/submit_problem_screen.dart';
import 'package:citizen_connect/features/problems/screens/problems_list_screen.dart';

/// Problems dashboard screen showing statistics and entry points
class ProblemsDashboardScreen extends StatefulWidget {
  const ProblemsDashboardScreen({super.key});

  @override
  State<ProblemsDashboardScreen> createState() => _ProblemsDashboardScreenState();
}

class _ProblemsDashboardScreenState extends State<ProblemsDashboardScreen> {
  final _dataService = ProblemsDataService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.problems),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Problem Tracking',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Monitor the status of your reported issues',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Status cards
              StatusCard(
                title: AppStrings.totalProblems,
                count: _dataService.getTotalCount().toString(),
                icon: Icons.assignment_outlined,
                color: AppColors.primary,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ProblemsListScreen(),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 12),
              
              StatusCard(
                title: AppStrings.viewedByLeaders,
                count: _dataService.getViewedCount().toString(),
                icon: Icons.visibility_outlined,
                color: AppColors.statusViewed,
              ),
              
              const SizedBox(height: 12),
              
              StatusCard(
                title: AppStrings.pendingProblems,
                count: _dataService.getPendingCount().toString(),
                icon: Icons.pending_outlined,
                color: AppColors.statusPending,
              ),
              
              const SizedBox(height: 12),
              
              StatusCard(
                title: AppStrings.answeredProblems,
                count: _dataService.getAnsweredCount().toString(),
                icon: Icons.check_circle_outline,
                color: AppColors.statusAnswered,
              ),
              
              const SizedBox(height: 12),
              
              StatusCard(
                title: AppStrings.escalatedProblems,
                count: _dataService.getEscalatedCount().toString(),
                icon: Icons.arrow_upward_outlined,
                color: AppColors.statusEscalated,
              ),
              
              const SizedBox(height: 32),
              
              // Quick actions
              Text(
                'Quick Actions',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              
              const SizedBox(height: 16),
              
              // View all problems button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const ProblemsListScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.list_alt),
                  label: const Text('View All Problems'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      
      // Floating action button for submitting new problem
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const SubmitProblemScreen(),
            ),
          );
          
          // Refresh if a problem was submitted
          if (result == true && mounted) {
            setState(() {});
          }
        },
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.reportProblem),
      ),
    );
  }
}
