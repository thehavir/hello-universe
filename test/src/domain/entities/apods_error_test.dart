import 'package:hello_universe/src/domain/entities/apods_error.dart';
import 'package:test/test.dart';

void main() {
  final stackTrace = StackTrace.current;

  test('is equal when all fields are equal', () {
    expect(ApodsError('error', stackTrace), ApodsError('error', stackTrace));
  });

  <String, ApodsError>{
    'error': ApodsError('other', stackTrace),
    'stackTrace': ApodsError('error', StackTrace.fromString('other')),
  }.forEach((field, other) {
    test('is not equal when $field differs', () {
      expect(other, isNot(ApodsError('error', stackTrace)));
    });
  });
}
