import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import '../../../config/app_colors.dart';
import '../../../models/vendor_registration.dart';
import '../../../widgets/common/custom_button.dart';

class VendorRegistrationScreen extends StatefulWidget {
  const VendorRegistrationScreen({super.key});

  @override
  State<VendorRegistrationScreen> createState() =>
      _VendorRegistrationScreenState();
}

class _VendorRegistrationScreenState extends State<VendorRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _businessNameController = TextEditingController();
  final _gstController = TextEditingController();
  final _passwordController = TextEditingController();
  final _dateOfBirthController = TextEditingController();

  String _selectedCountryCode = '+91';
  String _selectedBusinessType = '';
  String? _uploadedFile;
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  final VendorRegistrationData _registrationData = VendorRegistrationData(
    dateOfBirth: DateTime(1990, 1, 1),
  );

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _businessNameController.dispose();
    _gstController.dispose();
    _passwordController.dispose();
    _dateOfBirthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.primary),
          onPressed: () {
            if (Navigator.canPop(context)) {
              context.pop();
            } else {
              context.go('/login');
            }
          },
        ),
        title: const Text(
          'Register',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          // Testing Next Arrow Button
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, color: AppColors.primary),
            onPressed: () {
              // Fill with test data for quick testing
              _fullNameController.text = 'Test User';
              _phoneController.text = '9876543210';
              _emailController.text = 'test@example.com';
              _businessNameController.text = 'Test Business';
              _gstController.text = 'TEST123456';
              _dateOfBirthController.text = '01-01-1990';
              _passwordController.text = 'testpass123';

              // Set registration data
              _registrationData.fullName = 'Test User';
              _registrationData.phoneNumber = '+919876543210';
              _registrationData.email = 'test@example.com';
              _registrationData.businessName = 'Test Business';
              _registrationData.gstNumber = 'TEST123456';
              _registrationData.businessType = 'Car Parking';
              _registrationData.dateOfBirth = DateTime(1990, 1, 1);
              _registrationData.password = 'testpass123';
              _registrationData.govtIdProof = 'test_file.pdf';

              // Navigate to next screen
              context.push('/vendor/parking-details', extra: _registrationData);
            },
            tooltip: 'Fill Test Data & Go Next (Testing Only)',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                'Register to ParkStation',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 30),

              // Full Name
              _buildTextField(
                controller: _fullNameController,
                label: 'Enter full name',
                onChanged: (value) => _registrationData.fullName = value,
              ),
              const SizedBox(height: 20),

              // Phone Number
              _buildPhoneNumberField(),
              const SizedBox(height: 20),

              // Email
              _buildTextField(
                controller: _emailController,
                label: 'Enter email address',
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) => _registrationData.email = value,
              ),
              const SizedBox(height: 20),

              // Business Name
              _buildTextField(
                controller: _businessNameController,
                label: 'Enter Business Name',
                onChanged: (value) => _registrationData.businessName = value,
              ),
              const SizedBox(height: 20),

              // GST Number
              _buildTextField(
                controller: _gstController,
                label: 'Enter GST Number / PAN / Aadhaar',
                onChanged: (value) => _registrationData.gstNumber = value,
              ),
              const SizedBox(height: 20),

              // Business Type Dropdown
              _buildBusinessTypeDropdown(),
              const SizedBox(height: 20),

              // Date of Birth
              _buildDateOfBirthField(),
              const SizedBox(height: 20),

              // Password
              _buildPasswordField(),
              const SizedBox(height: 30),

              // File Upload Section
              _buildFileUploadSection(),
              const SizedBox(height: 40),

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
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType? keyboardType,
    Function(String)? onChanged,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: AppColors.primary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.textWhite),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        filled: true,
        fillColor: AppColors.background,
      ),
      onChanged: onChanged,
      validator: validator,
    );
  }

  Widget _buildPhoneNumberField() {
    return Row(
      children: [
        // Country Code Dropdown
        Container(
          width: 80,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.secondary),
            borderRadius: BorderRadius.circular(12),
            color: AppColors.background,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedCountryCode,
              isExpanded: true,
              style: const TextStyle(color: AppColors.primary),
              items: const [
                DropdownMenuItem(value: '+91', child: Text('+91')),
                DropdownMenuItem(value: '+1', child: Text('+1')),
                DropdownMenuItem(value: '+44', child: Text('+44')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedCountryCode = value!;
                });
              },
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Phone Number Input
        Expanded(
          child: TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            style: const TextStyle(color: AppColors.primary),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            decoration: InputDecoration(
              labelText: 'Enter phone number',
              labelStyle: const TextStyle(color: AppColors.textWhite),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.secondary),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
              filled: true,
              fillColor: AppColors.background,
            ),
            onChanged: (value) =>
                _registrationData.phoneNumber = '$_selectedCountryCode$value',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Phone number is required';
              }
              if (value.length < 10) {
                return 'Please enter a valid phone number';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBusinessTypeDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.background,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedBusinessType.isEmpty ? null : _selectedBusinessType,
          hint: const Text(
            'Business Type',
            style: TextStyle(color: AppColors.textWhite),
          ),
          isExpanded: true,
          style: const TextStyle(color: AppColors.primary),
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
          items: VendorRegistrationData.businessTypes.map((String type) {
            return DropdownMenuItem<String>(value: type, child: Text(type));
          }).toList(),
          onChanged: (String? value) {
            setState(() {
              _selectedBusinessType = value ?? '';
              _registrationData.businessType = value ?? '';
            });
          },
        ),
      ),
    );
  }

  Widget _buildDateOfBirthField() {
    return TextFormField(
      controller: _dateOfBirthController,
      readOnly: true,
      style: const TextStyle(color: AppColors.primary),
      decoration: InputDecoration(
        labelText: 'Enter date of birth',
        labelStyle: const TextStyle(color: AppColors.textWhite),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        filled: true,
        fillColor: AppColors.background,
        suffixIcon: IconButton(
          icon: const Icon(Icons.calendar_today, color: AppColors.primary),
          onPressed: _selectDateOfBirth,
        ),
      ),
      onTap: _selectDateOfBirth,
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: !_isPasswordVisible,
      style: const TextStyle(color: AppColors.primary),
      decoration: InputDecoration(
        labelText: 'Create Password',
        labelStyle: const TextStyle(color: AppColors.textWhite),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        filled: true,
        fillColor: AppColors.background,
        suffixIcon: IconButton(
          icon: Icon(
            _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
            color: AppColors.primary,
          ),
          onPressed: () {
            setState(() {
              _isPasswordVisible = !_isPasswordVisible;
            });
          },
        ),
      ),
      onChanged: (value) => _registrationData.password = value,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Password is required';
        }
        if (value.length < 6) {
          return 'Password must be at least 6 characters';
        }
        return null;
      },
    );
  }

  Widget _buildFileUploadSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Govt. ID Proof',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Accepted formats: Aadhaar, PAN, Driving License',
          style: TextStyle(color: AppColors.textWhite, fontSize: 14),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _uploadFile,
          child: Container(
            width: double.infinity,
            height: 120,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.secondary,
                style: BorderStyle.solid,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(12),
              color: AppColors.background,
            ),
            child: _uploadedFile != null
                ? _buildUploadedFileDisplay()
                : _buildUploadPrompt(),
          ),
        ),
      ],
    );
  }

  Widget _buildUploadedFileDisplay() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Icon(Icons.picture_as_pdf, color: AppColors.primary, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _uploadedFile!.split('/').last,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              setState(() {
                _uploadedFile = null;
                _registrationData.govtIdProof = null;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUploadPrompt() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.upload, color: AppColors.primary, size: 32),
        SizedBox(height: 8),
        Text(
          'Tap to upload Govt. ID or drag file',
          style: TextStyle(color: AppColors.textWhite, fontSize: 14),
        ),
      ],
    );
  }

  Future<void> _selectDateOfBirth() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _registrationData.dateOfBirth,
      firstDate: DateTime(1900),
      lastDate: DateTime.now().subtract(
        const Duration(days: 6570),
      ), // 18 years ago
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: AppColors.background,
              surface: AppColors.background,
              onSurface: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _registrationData.dateOfBirth) {
      setState(() {
        _registrationData.dateOfBirth = picked;
        _dateOfBirthController.text =
            '${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}';
      });
    }
  }

  Future<void> _uploadFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (result != null) {
        setState(() {
          _uploadedFile = result.files.first.path ?? result.files.first.name;
          _registrationData.govtIdProof = _uploadedFile;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error uploading file: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Check if file is uploaded
    if (_uploadedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please upload a government ID proof'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Validate all data
      final errors = _registrationData.validatePersonalDetails();
      if (errors.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              errors.values.first ?? 'Please fill all required fields',
            ),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Navigate to parking space details screen
      context.push('/vendor/parking-details', extra: _registrationData);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
}
