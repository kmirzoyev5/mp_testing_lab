/// Fixed version of null_crash_bug.dart with proper null-safety handling

class UserProfile {
  String? name;
  int? age;
  
  UserProfile({this.name, this.age});
  
  String getDisplayName() {
    // FIX: Check for null and provide default value
    return (name ?? 'Guest').toUpperCase();
  }
  
  String getGreeting() {
    // FIX: Use null-aware operator with default value
    return 'Hello, ${name ?? 'Guest'}!';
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
    // FIX: Check for null before accessing properties
    if (user != null) {
      print('User name: ${user.name ?? 'Unknown'}');
    } else {
      print('No user logged in');
    }
    
    // Alternative fix using null-aware operator:
    // print('User name: ${user?.name ?? 'Unknown'}');
  }
}

