class LoginModel {
  String email = '';
  String password = '';

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }
    if (!value.contains('@') || !value.contains('.')) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    return null;
  }

  bool login() {
    if (email == 'abc@gmail.com' && password == 'Hello@123') {
      return true;
    }
    return false;
  }
}
