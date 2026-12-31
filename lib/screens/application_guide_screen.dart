import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../models/civic_service.dart';
import 'application_form_screen.dart';

class ApplicationGuideScreen extends StatefulWidget {
  const ApplicationGuideScreen({super.key, required this.service});

  final CivicService service;

  @override
  State<ApplicationGuideScreen> createState() => _ApplicationGuideScreenState();
}

class _ApplicationGuideScreenState extends State<ApplicationGuideScreen> {
  int _currentStep = 0;
  late final Set<int> _checkedEligibility = {};
  late final Set<int> _checkedDocuments = {};

  void _onContinue() {
    if (_currentStep < 3) {
      setState(() => _currentStep += 1);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ApplicationFormScreen(service: widget.service),
      ),
    );
  }

  void _onCancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final service = widget.service;

    return Scaffold(
      appBar: AppBar(title: Text('${service.title} Guide')),
      body: SafeArea(
        child: Stepper(
          currentStep: _currentStep,
          onStepTapped: (index) => setState(() => _currentStep = index),
          onStepContinue: _onContinue,
          onStepCancel: _onCancel,
          controlsBuilder: (context, details) {
            final isLast = _currentStep == 3;
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: details.onStepContinue,
                    child: Text(isLast ? 'Proceed to Form' : 'Next'),
                  ),
                  const SizedBox(width: 12),
                  if (_currentStep > 0)
                    OutlinedButton(
                      onPressed: details.onStepCancel,
                      child: const Text('Back'),
                    ),
                ],
              ),
            );
          },
          steps: [
            Step(
              title: const Text('Check Eligibility'),
              isActive: _currentStep >= 0,
              state: _currentStep > 0 ? StepState.complete : StepState.indexed,
              content: Column(
                children: [
                  for (var i = 0; i < service.eligibility.length; i++)
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      value: _checkedEligibility.contains(i),
                      title: Text(
                        service.eligibility[i],
                        style: textTheme.bodyMedium,
                      ),
                      onChanged: (checked) {
                        setState(() {
                          if (checked ?? false) {
                            _checkedEligibility.add(i);
                          } else {
                            _checkedEligibility.remove(i);
                          }
                        });
                      },
                    ),
                ],
              ),
            ),
            Step(
              title: const Text('Required Documents'),
              isActive: _currentStep >= 1,
              state: _currentStep > 1 ? StepState.complete : StepState.indexed,
              content: Column(
                children: [
                  for (var i = 0; i < service.requirements.length; i++)
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      value: _checkedDocuments.contains(i),
                      title: Text(
                        service.requirements[i],
                        style: textTheme.bodyMedium,
                      ),
                      onChanged: (checked) {
                        setState(() {
                          if (checked ?? false) {
                            _checkedDocuments.add(i);
                          } else {
                            _checkedDocuments.remove(i);
                          }
                        });
                      },
                    ),
                ],
              ),
            ),
            Step(
              title: const Text('Follow Procedure'),
              isActive: _currentStep >= 2,
              state: _currentStep > 2 ? StepState.complete : StepState.indexed,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < service.procedure.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: AppColors.secondary.withValues(
                              alpha: 0.12,
                            ),
                            child: Text(
                              '${i + 1}',
                              style: textTheme.labelMedium?.copyWith(
                                color: AppColors.secondary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              service.procedure[i],
                              style: textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Step(
              title: const Text('Submit on Official Portal'),
              isActive: _currentStep >= 3,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Eligibility checked: ${_checkedEligibility.length}/${service.eligibility.length}',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Documents ready: ${_checkedDocuments.length}/${service.requirements.length}',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Official portal: ${service.officialUrl}',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
