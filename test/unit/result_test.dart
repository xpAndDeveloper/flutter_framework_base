import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  group('Result<T>', () {
    group('Success', () {
      test('isSuccess returns true', () {
        const result = Success(42);
        expect(result.isSuccess, isTrue);
      });

      test('isFailure returns false', () {
        const result = Success(42);
        expect(result.isFailure, isFalse);
      });

      test('dataOrNull returns the value', () {
        const result = Success('hello');
        expect(result.dataOrNull, equals('hello'));
      });

      test('errorOrNull returns null', () {
        const result = Success(42);
        expect(result.errorOrNull, isNull);
      });

      test('fold calls onSuccess with the value', () {
        const result = Success(10);
        final out = result.fold(
          onSuccess: (data) => data * 2,
          onFailure: (_) => -1,
        );
        expect(out, equals(20));
      });
    });

    group('Failure', () {
      const exception = ValidationException('invalid input');

      test('isSuccess returns false', () {
        const result = Failure<int>(exception);
        expect(result.isSuccess, isFalse);
      });

      test('isFailure returns true', () {
        const result = Failure<int>(exception);
        expect(result.isFailure, isTrue);
      });

      test('dataOrNull returns null', () {
        const result = Failure<int>(exception);
        expect(result.dataOrNull, isNull);
      });

      test('errorOrNull returns the exception', () {
        const result = Failure<int>(exception);
        expect(result.errorOrNull, same(exception));
      });

      test('fold calls onFailure with the exception', () {
        const result = Failure<int>(exception);
        final out = result.fold(
          onSuccess: (_) => 'ok',
          onFailure: (e) => e.message,
        );
        expect(out, equals('invalid input'));
      });

      test('two Failure with equal exceptions are equal', () {
        const a = Failure<int>(ValidationException('invalid input'));
        const b = Failure<int>(ValidationException('invalid input'));
        expect(a, equals(b));
        expect(a.hashCode, equals(b.hashCode));
      });

      test('two Failure with different messages are not equal', () {
        const a = Failure<int>(ValidationException('error A'));
        const b = Failure<int>(ValidationException('error B'));
        expect(a, isNot(equals(b)));
      });

      test('two AppException with same content are equal', () {
        const a = ValidationException('same message');
        const b = ValidationException('same message');
        expect(a, equals(b));
        expect(a.hashCode, equals(b.hashCode));
      });

      test('ValidationException with different field are not equal', () {
        const a = ValidationException('required', field: 'email');
        const b = ValidationException('required', field: 'phone');
        expect(a, isNot(equals(b)));
      });
    });

    // ── map ────────────────────────────────────────────────────────────────

    group('map', () {
      test('Success: transform is called and returns new Success', () {
        const result = Success(5);
        final mapped = result.map((v) => v * 3);

        expect(mapped.isSuccess, isTrue);
        expect(mapped.dataOrNull, equals(15));
      });

      test('Success: map changes the generic type correctly', () {
        const result = Success(42);
        final mapped = result.map((v) => v.toString());

        expect(mapped, isA<Success<String>>());
        expect(mapped.dataOrNull, equals('42'));
      });

      test('Failure: transform is NOT called, Failure is passed through', () {
        const exception = UnexpectedException('something went wrong');
        const result = Failure<int>(exception);

        var transformCalled = false;
        final mapped = result.map<String>((v) {
          transformCalled = true;
          return v.toString();
        });

        expect(transformCalled, isFalse);
        expect(mapped.isFailure, isTrue);
        expect(mapped.errorOrNull, same(exception));
      });

      test('Failure: error identity is preserved across type change', () {
        const exception = ValidationException('bad value');
        const result = Failure<int>(exception);
        final mapped = result.map<double>((v) => v.toDouble());

        expect(mapped.errorOrNull, same(exception));
      });
    });
  });
}
