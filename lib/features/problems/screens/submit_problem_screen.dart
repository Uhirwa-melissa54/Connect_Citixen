import 'package:flutter/material.dart';
import 'package:citizen_connect/core/constants/app_colors.dart';
import 'package:citizen_connect/core/constants/app_strings.dart';
import 'package:citizen_connect/core/utils/problems_data_service.dart';
import 'package:citizen_connect/features/shared/widgets/custom_button.dart';
import 'package:citizen_connect/features/shared/widgets/custom_text_field.dart';
import 'package:citizen_connect/models/problem.dart';

/// Multi-step screen for submitting a new problem
class SubmitProblemScreen extends StatefulWidget {
  const SubmitProblemScreen({super.key});

  @override
  State<SubmitProblemScreen> createState() => _SubmitProblemScreenState();
}

class _SubmitProblemScreenState extends State<SubmitProblemScreen> {
  final _pageController = PageController();
  int _currentStep = 0;
  
  // Form data
  String? _selectedRecipient;
  String? _selectedCategory;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  final _dataService = ProblemsDataService();
  
  // Recipient options
  final List<Map<String, dynamic>> _recipients = [
    {
      'role': AppStrings.cellOfficer,
      'enabled': true,
      'icon': Icons.person_outline,
    },
    {
      'role': AppStrings.villageLeader,
      'enabled': true,
      'icon': Icons.account_balance_outlined,
    },
    {
      'role': AppStrings.sectorOfficer,
      'enabled': false,
      'icon': Icons.business_outlined,
    },
    {
      'role': AppStrings.districtOfficer,
      'enabled': false,
      'icon': Icons.location_city_outlined,
    },
    {
      'role': AppStrings.higherAuthorities,
      'enabled': false,
      'icon': Icons.admin_panel_settings_outlined,
    },
  ];
  
  // Category options
  final List<Map<String, dynamic>> _categories = [
    {
      'name': AppStrings.conflicts,
      'icon': Icons.people_outline,
      'color': AppColors.error,
    },
    {
      'name': AppStrings.infrastructure,
      'icon': Icons.construction_outlined,
      'color': AppColors.statusPending,
    },
    {
      'name': AppStrings.security,
      'icon': Icons.security_outlined,
      'color': AppColors.statusEscalated,
    },
    {
      'name': AppStrings.health,
      'icon': Icons.local_hospital_outlined,
      'color': AppColors.statusAnswered,
    },
    {
      'name': AppStrings.education,
      'icon': Icons.school_outlined,
      'color': AppColors.statusViewed,
    },
    {
      'name': AppStrings.other,
      'icon': Icons.help_outline,
      'color': AppColors.textSecondary,
    },
  ];
  
  @override
  void dispose() {
    _pageController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
  
  void _nextStep() {
    if (_currentStep < 3) {
      setState(() => _currentStep++);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
  
  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
  
  bool _canProceedFromStep(int step) {
    switch (step) {
      case 0:
        return _selectedRecipient != null;
      case 1:
        return _selectedCategory != null;
      case 2:
        return _titleController.text.isNotEmpty && 
               _descriptionController.text.isNotEmpty;
      case 3:
        return true;
      default:
        return false;
    }
  }
  
  void _submitProblem() {
    // Create new problem
    final problem = Problem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text,
      description: _descriptionController.text,
      category: _selectedCategory!,
      recipientRole: _selectedRecipient!,
      status: ProblemStatus.pending,
      submittedAt: DateTime.now(),
    );
    
    _dataService.addProblem(problem);
    
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Problem submitted successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
    
    // Return to previous screen with success flag
    Navigator.of(context).pop(true);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.submitProblem),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            color: AppColors.surfaceVariant,
            child: Row(
              children: List.generate(4, (index) {
                final isActive = index == _currentStep;
                final isCompleted = index < _currentStep;
                
                return Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: isCompleted || isActive
                                ? AppColors.primary
                                : AppColors.border,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      if (index < 3) const SizedBox(width: 4),
                    ],
                  ),
                );
              }),
            ),
          ),
          
          // Step content
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildRecipientStep(),
                _buildCategoryStep(),
                _buildDescriptionStep(),
                _buildReviewStep(),
              ],
            ),
          ),
          
          // Navigation buttons
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  if (_currentStep > 0)
                    Expanded(
                      child: CustomButton(
                        text: AppStrings.back,
                        onPressed: _previousStep,
                        isOutlined: true,
                      ),
                    ),
                  if (_currentStep > 0) const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      text: _currentStep == 3 ? AppStrings.submit : AppStrings.next,
                      onPressed: _canProceedFromStep(_currentStep)
                          ? (_currentStep == 3 ? _submitProblem : _nextStep)
                          : () {},
                      backgroundColor: _canProceedFromStep(_currentStep)
                          ? null
                          : AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildRecipientStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Step 1: ${AppStrings.selectRecipient}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Choose who should receive your problem report',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          // Escalation note
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.info.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.info.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: AppColors.info,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    AppStrings.escalationNote,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.info,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Recipient options
          ...List.generate(_recipients.length, (index) {
            final recipient = _recipients[index];
            final isEnabled = recipient['enabled'] as bool;
            final isSelected = _selectedRecipient == recipient['role'];
            
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Material(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.1)
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  onTap: isEnabled
                      ? () {
                          setState(() {
                            _selectedRecipient = recipient['role'] as String;
                          });
                        }
                      : null,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.border,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          recipient['icon'] as IconData,
                          color: isEnabled
                              ? (isSelected ? AppColors.primary : AppColors.textPrimary)
                              : AppColors.textTertiary,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            recipient['role'] as String,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: isEnabled
                                  ? AppColors.textPrimary
                                  : AppColors.textTertiary,
                            ),
                          ),
                        ),
                        if (!isEnabled)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.textTertiary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'Locked',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.textTertiary,
                              ),
                            ),
                          ),
                        if (isSelected)
                          const Icon(
                            Icons.check_circle,
                            color: AppColors.primary,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
  
  Widget _buildCategoryStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Step 2: ${AppStrings.selectCategory}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'What type of problem are you reporting?',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          // Category grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategory == category['name'];
              
              return Material(
                color: isSelected
                    ? (category['color'] as Color).withOpacity(0.1)
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _selectedCategory = category['name'] as String;
                    });
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? category['color'] as Color
                            : AppColors.border,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          category['icon'] as IconData,
                          size: 40,
                          color: isSelected
                              ? category['color'] as Color
                              : AppColors.textSecondary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          category['name'] as String,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: isSelected
                                ? category['color'] as Color
                                : AppColors.textPrimary,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
  
  Widget _buildDescriptionStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Step 3: ${AppStrings.problemDescription}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Provide details about the problem',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          // Title field
          CustomTextField(
            label: 'Problem Title',
            hint: 'Brief summary of the problem',
            controller: _titleController,
          ),
          
          const SizedBox(height: 20),
          
          // Description field
          CustomTextField(
            label: 'Detailed Description',
            hint: AppStrings.enterDescription,
            controller: _descriptionController,
            maxLines: 8,
            minLines: 8,
          ),
          
          const SizedBox(height: 20),
          
          // AI help button (UI only)
          OutlinedButton.icon(
            onPressed: () {
              // Show dialog explaining this is UI only
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('AI Assistant'),
                  content: const Text(
                    'This feature would help you categorize your problem using AI. '
                    'In a full implementation, it would analyze your description and suggest the most appropriate category.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Got it'),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.psychology_outlined),
            label: const Text(AppStrings.askAI),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              side: BorderSide(color: AppColors.statusEscalated),
              foregroundColor: AppColors.statusEscalated,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildReviewStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Step 4: ${AppStrings.reviewSubmit}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Review your problem report before submitting',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          // Review card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildReviewItem(
                  'Recipient',
                  _selectedRecipient ?? '',
                  Icons.person_outline,
                ),
                const Divider(height: 32),
                _buildReviewItem(
                  'Category',
                  _selectedCategory ?? '',
                  Icons.category_outlined,
                ),
                const Divider(height: 32),
                _buildReviewItem(
                  'Title',
                  _titleController.text,
                  Icons.title_outlined,
                ),
                const Divider(height: 32),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.description_outlined,
                          size: 20,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Description',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _descriptionController.text,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildReviewItem(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
