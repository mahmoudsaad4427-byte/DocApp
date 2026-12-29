class ValidateEmailAndPassword {
  String? validateEmail(String? value) {
  final text = value?.trim() ?? '';
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  if (text.isEmpty) {
    return 'Please enter your email';
  }
  if (!emailRegex.hasMatch(text)) {
    return 'Invalid email address';
  }
  return null;
}
String? validatepassword(String? value) {
  final text = value ?? '';

  if (text.isEmpty) {
    return 'Please enter your password';
  }
  if (text.length < 6) {
    return 'Please enter a valid password';
  }
  return null;
}
}