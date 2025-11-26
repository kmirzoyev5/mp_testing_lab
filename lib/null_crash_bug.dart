/// This file contains a null pointer error for debugging exercise
/// The bug: UserProfile.name can be null but is accessed without null check

class UserProfile {
  String? name;
  int? age;
  
  UserProfile({this.name, this.age});
  
  String getDisplayName() {
    // BUG: name can be null, but we're accessing it without checking
    return name.toUpperCase(); // This will crash if name is null
  }
  
  String getGreeting() {
    // BUG: name is accessed without null check
    return 'Hello, $name!'; // This will show "Hello, null!" but won't crash
  }
  
  int? getAgeInYears() {
    return age; // This is fine, returns nullable
  }
}

class UserService {
  UserProfile? getCurrentUser() {
    // Simulate: sometimes returns null
    return null;
  }
  
  void printUserInfo() {
    final user = getCurrentUser();
    // BUG: user can be null, but we're accessing user.name without checking
    print('User name: ${user.name}'); // This will crash
  }
}

