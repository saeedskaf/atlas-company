import 'package:atlas_company/src/models/user.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final loginPayload = <String, dynamic>{
    'message': 'success',
    'result': <String, dynamic>{
      'id': 7,
      'username': 'tech1',
      'email': 'tech1@example.com',
      'name': 'Field Technician',
      'isAdmin': false,
      'profile': <String, dynamic>{
        'id': 3,
        'company_name': 'Atlas Company',
        'isMaint': true,
        'isManager': false,
        'isMangerMaint': false,
        'isEmp': true,
        'user': 7,
      },
    },
  };

  group('User.fromJson', () {
    test('parses the full login payload, including the nested profile', () {
      final user = User.fromJson(loginPayload);

      expect(user.message, 'success');
      expect(user.result?.id, 7);
      expect(user.result?.username, 'tech1');
      expect(user.result?.isAdmin, isFalse);
      expect(user.result?.profile?.companyName, 'Atlas Company');
      expect(user.result?.profile?.isMaint, isTrue);
    });

    test('treats a missing result as null rather than throwing', () {
      final user = User.fromJson(<String, dynamic>{
        'message': 'no user',
        'result': null,
      });

      expect(user.message, 'no user');
      expect(user.result, isNull);
    });
  });

  group('User.toJson', () {
    test('round-trips back to an equivalent model', () {
      final original = User.fromJson(loginPayload);
      final restored = User.fromJson(original.toJson());

      expect(restored.result?.id, original.result?.id);
      expect(restored.result?.email, original.result?.email);
      expect(restored.result?.profile?.companyName,
          original.result?.profile?.companyName);
      expect(restored.result?.profile?.isEmp, original.result?.profile?.isEmp);
    });

    test('maps companyName back to the snake_case API key', () {
      final json = User.fromJson(loginPayload).toJson();

      expect(json['result']['profile']['company_name'], 'Atlas Company');
    });
  });
}
