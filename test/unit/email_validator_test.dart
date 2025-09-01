import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing_project/validators/email_validator.dart';

void main() {
  test("Valid email returns true", () {
    final result = validateEmail("test@example.com");
    expect(result, true);
  });

  test("Invalid email returns false", () {
    final result = validateEmail("invalidemail");
    expect(result, false);
  });
}
