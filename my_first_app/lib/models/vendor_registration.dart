class VendorRegistrationData {
  // Personal Details
  String fullName;
  String phoneNumber;
  String email;
  String businessName;
  String gstNumber;
  String businessType;
  DateTime dateOfBirth;
  String password;
  String? govtIdProof; // File path or URL

  // Parking Space Details
  String propertyType;
  List<String> supportedVehicles;
  int numberOfSlots;
  String operatingHours;
  String ratePerHour;
  List<String> uploadedImages; // File paths or URLs

  VendorRegistrationData({
    this.fullName = '',
    this.phoneNumber = '',
    this.email = '',
    this.businessName = '',
    this.gstNumber = '',
    this.businessType = '',
    required this.dateOfBirth,
    this.password = '',
    this.govtIdProof,
    this.propertyType = '',
    this.supportedVehicles = const [],
    this.numberOfSlots = 0,
    this.operatingHours = '',
    this.ratePerHour = '',
    this.uploadedImages = const [],
  });

  // Business Types
  static const List<String> businessTypes = [
    'Car Parking',
    'Bike Parking',
    'Multi-level Parking',
    'Street Parking',
    'Mall Parking',
    'Airport Parking',
    'Other',
  ];

  // Property Types
  static const List<String> propertyTypes = [
    'Basement',
    'Ground Floor',
    'Multi-level',
    'Open Space',
    'Garage',
    'Street Side',
    'Other',
  ];

  // Supported Vehicles
  static const List<String> vehicleTypes = [
    '2-Wheeler',
    '4-Wheeler',
    'EV',
    'SUV',
    'Custom',
  ];

  // Number of Slots options
  static const List<int> slotNumbers = [
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    15,
    20,
    25,
    30,
    40,
    50,
    75,
    100,
    150,
    200,
  ];

  // Rate per hour options
  static const List<String> rateOptions = [
    '₹10/hour',
    '₹15/hour',
    '₹20/hour',
    '₹25/hour',
    '₹30/hour',
    '₹40/hour',
    '₹50/hour',
    '₹75/hour',
    '₹100/hour',
    'Custom',
  ];

  // Validate personal details
  Map<String, String?> validatePersonalDetails() {
    Map<String, String?> errors = {};

    if (fullName.trim().isEmpty) {
      errors['fullName'] = 'Full name is required';
    }

    if (phoneNumber.trim().isEmpty) {
      errors['phoneNumber'] = 'Phone number is required';
    } else if (phoneNumber.length < 10) {
      errors['phoneNumber'] = 'Please enter a valid phone number';
    }

    if (email.trim().isEmpty) {
      errors['email'] = 'Email is required';
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      errors['email'] = 'Please enter a valid email';
    }

    if (businessName.trim().isEmpty) {
      errors['businessName'] = 'Business name is required';
    }

    if (gstNumber.trim().isEmpty) {
      errors['gstNumber'] = 'GST/PAN/Aadhaar is required';
    }

    if (businessType.isEmpty) {
      errors['businessType'] = 'Business type is required';
    }

    if (password.trim().isEmpty) {
      errors['password'] = 'Password is required';
    } else if (password.length < 6) {
      errors['password'] = 'Password must be at least 6 characters';
    }

    if (govtIdProof == null || govtIdProof!.isEmpty) {
      errors['govtIdProof'] = 'Government ID proof is required';
    }

    return errors;
  }

  // Validate parking space details
  Map<String, String?> validateParkingDetails() {
    Map<String, String?> errors = {};

    if (propertyType.isEmpty) {
      errors['propertyType'] = 'Property type is required';
    }

    if (supportedVehicles.isEmpty) {
      errors['supportedVehicles'] = 'At least one vehicle type is required';
    }

    if (numberOfSlots == 0) {
      errors['numberOfSlots'] = 'Number of slots is required';
    }

    if (operatingHours.trim().isEmpty) {
      errors['operatingHours'] = 'Operating hours are required';
    }

    if (ratePerHour.isEmpty) {
      errors['ratePerHour'] = 'Rate per hour is required';
    }

    if (uploadedImages.isEmpty) {
      errors['uploadedImages'] = 'At least one image is required';
    }

    return errors;
  }

  // Check if personal details are complete
  bool get isPersonalDetailsComplete {
    return fullName.isNotEmpty &&
        phoneNumber.isNotEmpty &&
        email.isNotEmpty &&
        businessName.isNotEmpty &&
        gstNumber.isNotEmpty &&
        businessType.isNotEmpty &&
        password.isNotEmpty &&
        govtIdProof != null &&
        govtIdProof!.isNotEmpty;
  }

  // Check if parking details are complete
  bool get isParkingDetailsComplete {
    return propertyType.isNotEmpty &&
        supportedVehicles.isNotEmpty &&
        numberOfSlots > 0 &&
        operatingHours.isNotEmpty &&
        ratePerHour.isNotEmpty &&
        uploadedImages.isNotEmpty;
  }

  // Get formatted summary for review
  Map<String, String> getServiceSummary() {
    return {
      'Service Type': businessType,
      'Property Type': propertyType,
      'Supported Vehicle': supportedVehicles.join(', '),
      'No. of Slots': numberOfSlots.toString(),
      'Operating Hours': operatingHours,
      'Rate per hour': '$ratePerHour (INC.TAXES)',
      'Image uploaded': govtIdProof ?? 'Not uploaded',
    };
  }
}
