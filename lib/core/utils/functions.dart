// import 'field_validation.dart';

// import 'package:timeago/timeago.dart' as timeago;

// FieldValidation emailValidation(String email) {
//   if (email.isEmpty) {
//     return FieldValidation(
//         validEnum: FieldValidEnum.invalidate, message: "Email is empty");
//   } else if (!RegExp(
//           r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
//       .hasMatch(email)) {
//     return FieldValidation(
//         validEnum: FieldValidEnum.invalidate, message: "Invalid email format");
//   } else {
//     return FieldValidation(validEnum: FieldValidEnum.validate);
//   }
// }

// FieldValidation passwordValidation(String password) {
//   if (password.isEmpty) {
//     return FieldValidation(
//         validEnum: FieldValidEnum.invalidate, message: "Password is empty");
//   } else if (password.length <= 6) {
//     return FieldValidation(
//         validEnum: FieldValidEnum.invalidate,
//         message: "Password must be at least 6 character long");
//   } else {
//     return FieldValidation(validEnum: FieldValidEnum.validate);
//   }
// }

bool isFullNameValid(String fullName) {
  if (fullName.isEmpty) {
    return false; // Name is empty
  }

  List<String> nameParts = fullName.trim().split(' ');

  if (nameParts.length < 2) {
    return false; // First and last name required
  }

  return true; // Full name is valid
}

String formatTimeDifference(DateTime dateTime) {
  final now = DateTime.now();
  final difference = now.difference(dateTime);

  if (difference.inDays > 0) {
    return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
  } else if (difference.inHours > 0) {
    return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
  } else if (difference.inMinutes > 0) {
    return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
  } else {
    return 'Just now';
  }
}
