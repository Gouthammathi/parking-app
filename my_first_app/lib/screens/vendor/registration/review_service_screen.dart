import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../config/app_colors.dart';
import '../../../models/vendor_registration.dart';
import '../../../widgets/common/custom_button.dart';

class ReviewServiceScreen extends StatefulWidget {
  final VendorRegistrationData registrationData;

  const ReviewServiceScreen({super.key, required this.registrationData});

  @override
  State<ReviewServiceScreen> createState() => _ReviewServiceScreenState();
}

class _ReviewServiceScreenState extends State<ReviewServiceScreen> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final serviceSummary = widget.registrationData.getServiceSummary();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.primary),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Review your Service',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          // Testing Next Arrow Button
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, color: AppColors.primary),
            onPressed: () {
              // Navigate directly to verification pending screen
              context.go('/vendor/verification-pending');
            },
            tooltip: 'Go to Verification Pending (Testing Only)',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Service Details Card
            _buildServiceDetailsCard(serviceSummary),
            const SizedBox(height: 30),

            // Add Another Service Button
            _buildAddAnotherServiceButton(),
            const SizedBox(height: 20),

            // Or Divider
            _buildOrDivider(),
            const SizedBox(height: 30),

            // Register Button
            CustomButton(
              text: 'Register',
              onPressed: _handleRegister,
              isLoading: _isLoading,
              width: double.infinity,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceDetailsCard(Map<String, String> serviceSummary) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Service Details',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 20),

          // Service Type
          _buildDetailRow(
            'Service Type',
            serviceSummary['Service Type'] ?? '',
            onEdit: () => _editField('Service Type'),
          ),
          const SizedBox(height: 16),

          // Property Type
          _buildDetailRow(
            'Property Type',
            serviceSummary['Property Type'] ?? '',
          ),
          const SizedBox(height: 16),

          // Supported Vehicle
          _buildDetailRow(
            'Supported Vehicle',
            serviceSummary['Supported Vehicle'] ?? '',
          ),
          const SizedBox(height: 16),

          // No. of Slots
          _buildDetailRow('No. of Slots', serviceSummary['No. of Slots'] ?? ''),
          const SizedBox(height: 16),

          // Operating Hours
          _buildDetailRow(
            'Operating Hours',
            serviceSummary['Operating Hours'] ?? '',
          ),
          const SizedBox(height: 16),

          // Rate per hour
          _buildDetailRow(
            'Rate per hour',
            serviceSummary['Rate per hour'] ?? '',
          ),
          const SizedBox(height: 16),

          // Image uploaded
          _buildDetailRow(
            'Image uploaded',
            serviceSummary['Image uploaded'] ?? '',
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {VoidCallback? onEdit}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.secondary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (onEdit != null) ...[
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: onEdit,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Icon(
                      Icons.edit,
                      color: AppColors.primary,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAddAnotherServiceButton() {
    return Container(
      width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.background,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _addAnotherService,
          borderRadius: BorderRadius.circular(12),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add, color: AppColors.primary, size: 20),
              SizedBox(width: 8),
              Text(
                'Add another service',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrDivider() {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: AppColors.secondary)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Or',
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(child: Container(height: 1, color: AppColors.secondary)),
      ],
    );
  }

  void _editField(String fieldName) {
    // Show edit dialog or navigate back to edit
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        title: Text(
          'Edit $fieldName',
          style: const TextStyle(color: AppColors.primary),
        ),
        content: Text(
          'This feature will allow you to edit the $fieldName field. For now, please go back to the previous screen to make changes.',
          style: const TextStyle(color: AppColors.secondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }

  void _addAnotherService() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text(
          'Add Another Service',
          style: TextStyle(color: AppColors.primary),
        ),
        content: const Text(
          'This feature will allow you to add multiple parking services. For now, you can register with one service and add more later from your dashboard.',
          style: TextStyle(color: AppColors.secondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }

  Future<void> _handleRegister() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate registration process
      await Future.delayed(const Duration(seconds: 2));

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registration completed successfully!'),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate to verification pending screen
        context.go('/vendor/verification-pending');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Registration failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
