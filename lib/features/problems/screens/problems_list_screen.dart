import 'package:flutter/material.dart';
import 'package:citizen_connect/core/constants/app_colors.dart';
import 'package:citizen_connect/core/constants/app_strings.dart';
import 'package:citizen_connect/core/utils/problems_data_service.dart';
import 'package:citizen_connect/features/problems/widgets/problem_card.dart';

/// Screen displaying list of all submitted problems
class ProblemsListScreen extends StatelessWidget {
  const ProblemsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dataService = ProblemsDataService();
    final problems = dataService.getProblems();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.problemsList),
      ),
      body: problems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inbox_outlined,
                    size: 80,
                    color: AppColors.textTertiary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppStrings.noProblems,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: problems.length,
              itemBuilder: (context, index) {
                return ProblemCard(
                  problem: problems[index],
                  onTap: () {
                    // TODO: Navigate to problem detail screen
                  },
                );
              },
            ),
    );
  }
}
