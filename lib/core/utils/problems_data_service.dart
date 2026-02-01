import 'package:citizen_connect/models/problem.dart';

/// Mock data service for problems
class ProblemsDataService {
  // Singleton pattern
  static final ProblemsDataService _instance = ProblemsDataService._internal();
  factory ProblemsDataService() => _instance;
  ProblemsDataService._internal();
  
  // Mock problems list
  final List<Problem> _problems = [
    Problem(
      id: '1',
      title: 'Road Damage on Main Street',
      description: 'There is a large pothole on Main Street near the market that needs urgent repair. It\'s causing traffic issues and is dangerous for motorcycles.',
      category: 'Infrastructure',
      recipientRole: 'Cell Officer',
      status: ProblemStatus.answered,
      submittedAt: DateTime.now().subtract(const Duration(days: 5)),
      viewedAt: DateTime.now().subtract(const Duration(days: 4)),
      answeredAt: DateTime.now().subtract(const Duration(days: 2)),
      response: 'We have scheduled the repair for next week. Thank you for reporting.',
    ),
    Problem(
      id: '2',
      title: 'Water Supply Issue',
      description: 'Our neighborhood has been without water for 3 days. Multiple families are affected.',
      category: 'Infrastructure',
      recipientRole: 'Village Leader',
      status: ProblemStatus.viewed,
      submittedAt: DateTime.now().subtract(const Duration(days: 3)),
      viewedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Problem(
      id: '3',
      title: 'Noise Complaint',
      description: 'Loud music from nearby bar continues past midnight every weekend, disturbing residents.',
      category: 'Conflicts',
      recipientRole: 'Cell Officer',
      status: ProblemStatus.pending,
      submittedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Problem(
      id: '4',
      title: 'Street Lighting Not Working',
      description: 'Several street lights in our area have been out for over a week, creating safety concerns.',
      category: 'Security',
      recipientRole: 'Village Leader',
      status: ProblemStatus.escalated,
      submittedAt: DateTime.now().subtract(const Duration(days: 7)),
      viewedAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
  ];
  
  List<Problem> getProblems() => List.unmodifiable(_problems);
  
  void addProblem(Problem problem) {
    _problems.insert(0, problem);
  }
  
  int getTotalCount() => _problems.length;
  
  int getViewedCount() => _problems.where((p) => 
    p.status == ProblemStatus.viewed || 
    p.status == ProblemStatus.answered ||
    p.status == ProblemStatus.resolved
  ).length;
  
  int getPendingCount() => _problems.where((p) => 
    p.status == ProblemStatus.pending
  ).length;
  
  int getAnsweredCount() => _problems.where((p) => 
    p.status == ProblemStatus.answered ||
    p.status == ProblemStatus.resolved
  ).length;
  
  int getEscalatedCount() => _problems.where((p) => 
    p.status == ProblemStatus.escalated
  ).length;
}
