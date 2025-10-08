# 🎭 Role-Based Architecture - Park Station

## Overview

Park Station is a **Single App with Dual Roles**:
- 👤 **User App** - Find and book parking spots
- 🏢 **Vendor App** - Manage parking spots and view earnings

Both roles exist in the same app with role-based navigation and screens!

---

## 📁 New Folder Structure

```
lib/screens/
├── shared/                    # Screens used by both roles
│   ├── auth/
│   │   ├── login_screen.dart        # Login with role toggle
│   │   └── register_screen.dart
│   ├── onboarding/
│   │   ├── splash_screen.dart
│   │   └── onboarding_screen.dart
│   └── profile/
│       ├── profile_screen.dart      # Adapts based on isVendor flag
│       └── settings_screen.dart
│
├── user/                      # User-only screens
│   ├── main_screens/
│   │   ├── main_navigation_screen.dart  # User bottom nav
│   │   └── home_screen.dart
│   ├── parking/
│   │   ├── parking_list_screen.dart
│   │   └── parking_detail_screen.dart
│   └── booking/
│       ├── booking_screen.dart
│       └── my_bookings_screen.dart
│
└── vendor/                    # Vendor-only screens
    ├── vendor_main_navigation.dart   # Vendor bottom nav
    ├── dashboard/
    │   └── vendor_dashboard_screen.dart
    ├── spots/
    │   └── manage_spots_screen.dart
    ├── bookings/
    │   └── vendor_bookings_screen.dart
    └── earnings/
        └── (Add your earnings screens here)
```

---

## 🔑 How Role-Based Access Works

### 1. User Model with Role

```dart
// lib/models/user.dart
enum UserRole {
  user,
  vendor,
}

class User {
  final UserRole role;
  
  bool get isVendor => role == UserRole.vendor;
  bool get isUser => role == UserRole.user;
}
```

### 2. Login Screen with Role Toggle

The login screen now has a toggle to select User or Vendor:

```dart
// User can switch between:
- User Mode → Routes to /home
- Vendor Mode → Routes to /vendor
```

Try it yourself:
1. Run the app
2. Go to Login
3. Toggle between "User" and "Vendor"
4. Login to see different apps!

### 3. Role-Based Navigation

After login:
```dart
if (user.isVendor) {
  context.go('/vendor');  // Vendor Dashboard
} else {
  context.go('/home');     // User Home
}
```

---

## 🗺️ Routes Map

### Shared Routes (Both Roles)
- `/` - Splash Screen
- `/onboarding` - Onboarding
- `/login` - Login (with role toggle)
- `/register` - Register
- `/settings` - Settings

### User Routes
- `/home` - User Home (bottom nav)
- `/parking-list` - Search Parking
- `/parking-detail/:id` - Parking Details
- `/booking` - Book Parking
- `/my-bookings` - My Bookings
- `/profile` - User Profile

### Vendor Routes
- `/vendor` - Vendor Dashboard (bottom nav)
- `/vendor/dashboard` - Dashboard
- `/vendor/spots` - Manage Spots
- `/vendor/add-spot` - Add New Spot
- `/vendor/edit-spot/:id` - Edit Spot
- `/vendor/bookings` - View Bookings
- `/vendor/earnings` - Earnings Report
- `/vendor/reports` - Analytics
- `/vendor/pricing` - Pricing Management
- `/vendor/profile` - Vendor Profile

---

## 🎯 Bottom Navigation

### User Bottom Nav (4 tabs)
1. 🏠 **Home** - Dashboard, search, quick actions
2. 🔍 **Search** - Find parking spots
3. 📖 **Bookings** - My bookings
4. 👤 **Profile** - User profile

### Vendor Bottom Nav (4 tabs)
1. 📊 **Dashboard** - Overview, stats, earnings
2. 🅿️ **My Spots** - Manage parking spots
3. 📋 **Bookings** - Customer bookings
4. 👤 **Profile** - Vendor profile

---

## 💻 Screen Count

### Currently Implemented
- **Shared Screens:** 6 (auth, onboarding, profile, settings)
- **User Screens:** 7 (home, parking, booking)
- **Vendor Screens:** 3 (dashboard, spots, bookings)
- **Total:** 16 screens ✅

### Ready to Add
- **User Screens:** ~40-50 more screens
- **Vendor Screens:** ~40-50 more screens
- **Total Capacity:** 100+ screens easily!

---

## 🚀 Testing Both Roles

### Test User App:
1. Run the app
2. Login screen → Select **"User"**
3. Login (any credentials for now)
4. You'll see:
   - User home screen
   - Search parking
   - Booking features
   - User profile

### Test Vendor App:
1. Run the app  
2. Login screen → Select **"Vendor"**
3. Login (any credentials for now)
4. You'll see:
   - Vendor dashboard with stats
   - Manage parking spots
   - View customer bookings
   - Vendor profile

---

## 📝 Adding Your Figma Designs

### For User Screens:
```
1. Identify screen type (parking, booking, profile, etc.)
2. Find corresponding file in lib/screens/user/
3. Replace placeholder UI with your design
4. Test with: Login as "User"
```

### For Vendor Screens:
```
1. Identify screen type (dashboard, spots, bookings, earnings)
2. Find/create file in lib/screens/vendor/
3. Add to router if new screen
4. Test with: Login as "Vendor"
```

### For Shared Screens:
```
1. These work for BOTH roles
2. Files in lib/screens/shared/
3. May need isVendor parameter to adapt UI
```

---

## 🔄 Switching Roles (Future Feature)

You can add a role-switching feature:

```dart
// In Profile Screen
ElevatedButton(
  onPressed: () {
    // Switch role
    if (isVendor) {
      context.go('/home');  // Switch to user
    } else {
      context.go('/vendor'); // Switch to vendor
    }
  },
  child: Text(isVendor ? 'Switch to User' : 'Switch to Vendor'),
)
```

---

## 🎨 Adapting Shared Screens

The Profile screen is a good example:

```dart
class ProfileScreen extends StatelessWidget {
  final bool isVendor;
  
  ProfileScreen({this.isVendor = false});
  
  @override
  Widget build(BuildContext context) {
    // Show different menu items based on role
    if (isVendor) {
      // Show vendor options (earnings, spots, etc.)
    } else {
      // Show user options (bookings, vehicles, etc.)
    }
  }
}
```

---

## 📊 Example Workflow

### User Journey:
```
Splash → Onboarding → Login (User) → Home → 
Search Parking → Parking Detail → Book → 
My Bookings → Profile
```

### Vendor Journey:
```
Splash → Onboarding → Login (Vendor) → Dashboard → 
Manage Spots → Add Spot → View Bookings → 
Earnings Report → Profile
```

---

## 🛠️ Quick Commands

```bash
# Test User App
flutter run
# Login screen → Toggle "User" → Login

# Test Vendor App  
flutter run
# Login screen → Toggle "Vendor" → Login

# Navigate directly (during development)
context.go('/home');      # User app
context.go('/vendor');    # Vendor app
```

---

## 💡 Best Practices

### 1. **Shared Code First**
- Put common widgets in `lib/widgets/`
- Reuse models, services, utils

### 2. **Role-Specific Logic**
- User features → `lib/screens/user/`
- Vendor features → `lib/screens/vendor/`
- Shared features → `lib/screens/shared/`

### 3. **Consistent Navigation**
- Always use `context.push()` or `context.go()`
- Use named routes from router
- Test both roles after changes

### 4. **Theme Consistency**
- Both roles use same theme
- Customize colors per role if needed
- Keep branding consistent

---

## 📋 Checklist for Adding Screens

- [ ] Determine if screen is User, Vendor, or Shared
- [ ] Create file in correct folder
- [ ] Add route if needed
- [ ] Update imports
- [ ] Test with appropriate role
- [ ] Update this documentation

---

## 🎉 You're Ready!

Your Park Station app now supports:
✅ Dual roles (User & Vendor)
✅ Role-based navigation
✅ Separate screen sets
✅ Shared authentication
✅ 16 working screens
✅ Room for 100+ more!

**Start adding your Figma designs screen by screen, testing with the appropriate role!**

---

**Happy Coding! 🚀**

