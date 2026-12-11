import 'package:flutter_test/flutter_test.dart';
import 'package:shop_catalog/utils/validators.dart';

void main() {
  group('Validators.name', () {
    test('rejects empty value', () {
      expect(Validators.name(''), isNotNull);
    });

    test('accepts a normal name', () {
      expect(Validators.name('Menna'), isNull);
    });
  });

  group('Validators.email', () {
    test('rejects empty value', () {
      expect(Validators.email(''), isNotNull);
    });

    test('rejects invalid email', () {
      expect(Validators.email('not-an-email'), isNotNull);
    });

    test('accepts valid email', () {
      expect(Validators.email('menna@example.com'), isNull);
    });
  });

  group('Validators.password', () {
    test('rejects short password', () {
      expect(Validators.password('123'), isNotNull);
    });

    test('accepts password with 6+ characters', () {
      expect(Validators.password('123456'), isNull);
    });
  });
}
