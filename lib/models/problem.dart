/// Represents a problem submitted by a citizen
class Problem {
  final String id;
  final String title;
  final String description;
  final String category;
  final String recipientRole;
  final ProblemStatus status;
  final DateTime submittedAt;
  final DateTime? viewedAt;
  final DateTime? answeredAt;
  final String? response;
  
  Problem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.recipientRole,
    required this.status,
    required this.submittedAt,
    this.viewedAt,
    this.answeredAt,
    this.response,
  });
  
  Problem copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? recipientRole,
    ProblemStatus? status,
    DateTime? submittedAt,
    DateTime? viewedAt,
    DateTime? answeredAt,
    String? response,
  }) {
    return Problem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      recipientRole: recipientRole ?? this.recipientRole,
      status: status ?? this.status,
      submittedAt: submittedAt ?? this.submittedAt,
      viewedAt: viewedAt ?? this.viewedAt,
      answeredAt: answeredAt ?? this.answeredAt,
      response: response ?? this.response,
    );
  }
}

/// Problem status enum
enum ProblemStatus {
  pending,
  viewed,
  answered,
  escalated,
  resolved,
}

/// Extension to get display text for status
extension ProblemStatusExtension on ProblemStatus {
  String get displayText {
    switch (this) {
      case ProblemStatus.pending:
        return 'Pending';
      case ProblemStatus.viewed:
        return 'Viewed';
      case ProblemStatus.answered:
        return 'Answered';
      case ProblemStatus.escalated:
        return 'Escalated';
      case ProblemStatus.resolved:
        return 'Resolved';
    }
  }
}
