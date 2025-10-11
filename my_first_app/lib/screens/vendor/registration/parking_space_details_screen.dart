import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import '../../../config/app_colors.dart';
import '../../../models/vendor_registration.dart';
import '../../../widgets/common/custom_button.dart';

class ParkingSpaceDetailsScreen extends StatefulWidget {
  final VendorRegistrationData registrationData;

  const ParkingSpaceDetailsScreen({super.key, required this.registrationData});

  @override
  State<ParkingSpaceDetailsScreen> createState() =>
      _ParkingSpaceDetailsScreenState();
}

class _ParkingSpaceDetailsScreenState extends State<ParkingSpaceDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _operatingHoursController = TextEditingController();

  String _selectedPropertyType = '';
  List<String> _selectedVehicleTypes = [];
  int _selectedNumberOfSlots = 0;
  String _selectedRate = '';
  List<String> _uploadedImages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _operatingHoursController.text = widget.registrationData.operatingHours;
    _selectedPropertyType = widget.registrationData.propertyType;
    _selectedVehicleTypes = List.from(
      widget.registrationData.supportedVehicles,
    );
    _selectedNumberOfSlots = widget.registrationData.numberOfSlots;
    _selectedRate = widget.registrationData.ratePerHour;
    _uploadedImages = List.from(widget.registrationData.uploadedImages);
  }

  @override
  void dispose() {
    _operatingHoursController.dispose();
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
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Add Your Parking Space',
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
              // Fill with test data for quick testing
              _selectedPropertyType = 'Basement';
              _selectedVehicleTypes = ['2-Wheeler', '4-Wheeler'];
              _selectedNumberOfSlots = 10;
              _operatingHoursController.text = '7:00 AM to 11:00 PM';
              _selectedRate = '₹30/hour';
              _uploadedImages = ['test_image1.png', 'test_image2.png'];

              // Set registration data
              widget.registrationData.propertyType = 'Basement';
              widget.registrationData.supportedVehicles = [
                '2-Wheeler',
                '4-Wheeler',
              ];
              widget.registrationData.numberOfSlots = 10;
              widget.registrationData.operatingHours = '7:00 AM to 11:00 PM';
              widget.registrationData.ratePerHour = '₹30/hour';
              widget.registrationData.uploadedImages = [
                'test_image1.png',
                'test_image2.png',
              ];

              // Navigate to next screen
              context.push(
                '/vendor/review-service',
                extra: widget.registrationData,
              );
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
              // Map Component (Placeholder)
              _buildMapComponent(),
              const SizedBox(height: 30),

              // Property Type Dropdown
              _buildPropertyTypeDropdown(),
              const SizedBox(height: 20),

              // Supported Vehicles (Multi-select buttons)
              _buildSupportedVehiclesSection(),
              const SizedBox(height: 20),

              // Number of Slots Dropdown
              _buildNumberOfSlotsDropdown(),
              const SizedBox(height: 20),

              // Operating Hours
              _buildOperatingHoursField(),
              const SizedBox(height: 20),

              // Rate per hour Dropdown
              _buildRateDropdown(),
              const SizedBox(height: 30),

              // Image Upload Section
              _buildImageUploadSection(),
              const SizedBox(height: 40),

              // Save & Continue Button
              CustomButton(
                text: 'Save & Continue',
                onPressed: _handleSaveAndContinue,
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

  Widget _buildMapComponent() {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary),
      ),
      child: Stack(
        children: [
          // Map placeholder with location pins
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.map,
                  color: AppColors.primary.withOpacity(0.3),
                  size: 48,
                ),
                const SizedBox(height: 8),
                Text(
                  'Interactive Map',
                  style: TextStyle(color: AppColors.secondary, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  'Dharavi • Bandra • Mumbai',
                  style: TextStyle(color: AppColors.textWhite, fontSize: 14),
                ),
              ],
            ),
          ),
          // Location pins overlay
          Positioned(
            top: 20,
            left: 30,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Dharavi',
                style: TextStyle(
                  color: AppColors.background,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          Positioned(
            top: 60,
            right: 40,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Bandra',
                style: TextStyle(
                  color: AppColors.background,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 30,
            left: 50,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Mumbai',
                style: TextStyle(
                  color: AppColors.background,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPropertyTypeDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.background,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedPropertyType.isEmpty ? null : _selectedPropertyType,
          hint: const Text(
            'Property type',
            style: TextStyle(color: AppColors.textWhite),
          ),
          isExpanded: true,
          style: const TextStyle(color: AppColors.primary),
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
          items: VendorRegistrationData.propertyTypes.map((String type) {
            return DropdownMenuItem<String>(value: type, child: Text(type));
          }).toList(),
          onChanged: (String? value) {
            setState(() {
              _selectedPropertyType = value ?? '';
              widget.registrationData.propertyType = value ?? '';
            });
          },
        ),
      ),
    );
  }

  Widget _buildSupportedVehiclesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Supported Vehicles',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: VendorRegistrationData.vehicleTypes.map((vehicleType) {
            final isSelected = _selectedVehicleTypes.contains(vehicleType);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedVehicleTypes.remove(vehicleType);
                  } else {
                    _selectedVehicleTypes.add(vehicleType);
                  }
                  widget.registrationData.supportedVehicles = List.from(
                    _selectedVehicleTypes,
                  );
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.background,
                  border: Border.all(color: AppColors.secondary),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  vehicleType,
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.background
                        : AppColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildNumberOfSlotsDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.background,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: _selectedNumberOfSlots == 0 ? null : _selectedNumberOfSlots,
          hint: const Text(
            'Number of Slots',
            style: TextStyle(color: AppColors.textWhite),
          ),
          isExpanded: true,
          style: const TextStyle(color: AppColors.primary),
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
          items: VendorRegistrationData.slotNumbers.map((int slots) {
            return DropdownMenuItem<int>(
              value: slots,
              child: Text(slots.toString()),
            );
          }).toList(),
          onChanged: (int? value) {
            setState(() {
              _selectedNumberOfSlots = value ?? 0;
              widget.registrationData.numberOfSlots = value ?? 0;
            });
          },
        ),
      ),
    );
  }

  Widget _buildOperatingHoursField() {
    return TextFormField(
      controller: _operatingHoursController,
      style: const TextStyle(color: AppColors.primary),
      decoration: InputDecoration(
        labelText: 'Operating Hours',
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
        suffixIcon: const Icon(Icons.access_time, color: AppColors.primary),
      ),
      onChanged: (value) => widget.registrationData.operatingHours = value,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Operating hours are required';
        }
        return null;
      },
    );
  }

  Widget _buildRateDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.background,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedRate.isEmpty ? null : _selectedRate,
          hint: const Text(
            'Rate per hour',
            style: TextStyle(color: AppColors.textWhite),
          ),
          isExpanded: true,
          style: const TextStyle(color: AppColors.primary),
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
          items: VendorRegistrationData.rateOptions.map((String rate) {
            return DropdownMenuItem<String>(value: rate, child: Text(rate));
          }).toList(),
          onChanged: (String? value) {
            setState(() {
              _selectedRate = value ?? '';
              widget.registrationData.ratePerHour = value ?? '';
            });
          },
        ),
      ),
    );
  }

  Widget _buildImageUploadSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Upload Picture',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Min 1 required (entrance or slot view)',
          style: TextStyle(color: AppColors.textWhite, fontSize: 14),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _uploadImages,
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
            child: _uploadedImages.isNotEmpty
                ? _buildUploadedImagesDisplay()
                : _buildUploadPrompt(),
          ),
        ),
      ],
    );
  }

  Widget _buildUploadedImagesDisplay() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _uploadedImages.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.secondary),
                        ),
                        child: const Icon(
                          Icons.image,
                          color: AppColors.primary,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _uploadedImages[index].split('/').last,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _uploadedImages.removeAt(index);
                            widget.registrationData.uploadedImages = List.from(
                              _uploadedImages,
                            );
                          });
                        },
                        child: const Icon(
                          Icons.delete,
                          color: Colors.red,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap to add more images',
            style: TextStyle(color: AppColors.textWhite, fontSize: 12),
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
          'Upload Photo',
          style: TextStyle(color: AppColors.textWhite, fontSize: 14),
        ),
      ],
    );
  }

  Future<void> _uploadImages() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true,
      );

      if (result != null) {
        setState(() {
          for (var file in result.files) {
            final filePath = file.path ?? file.name;
            if (!_uploadedImages.contains(filePath)) {
              _uploadedImages.add(filePath);
            }
          }
          widget.registrationData.uploadedImages = List.from(_uploadedImages);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error uploading images: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _handleSaveAndContinue() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Validate vehicle types selection
    if (_selectedVehicleTypes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one vehicle type'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Check if images are uploaded
    if (_uploadedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please upload at least one image'),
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
      final errors = widget.registrationData.validateParkingDetails();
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

      // Navigate to review screen
      context.push('/vendor/review-service', extra: widget.registrationData);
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
