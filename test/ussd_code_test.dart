import 'package:flutter_test/flutter_test.dart';
import 'package:nothing_dialer/services/ussd_code.dart';

void main() {
  group('isUssdOrMmiCode', () {
    test('detects standard USSD and MMI codes', () {
      expect(isUssdOrMmiCode('*121#'), isTrue);
      expect(isUssdOrMmiCode(' *123*1# '), isTrue);
      expect(isUssdOrMmiCode('#100#'), isTrue);
      expect(isUssdOrMmiCode('*#06#'), isTrue);
      expect(isUssdOrMmiCode('*#21#'), isTrue);
      expect(isUssdOrMmiCode('**21*9876543210#'), isTrue);
      expect(isUssdOrMmiCode('##002#'), isTrue);
      expect(isUssdOrMmiCode('*#*#4636#*#*'), isTrue);
    });

    test('does not match regular numbers or star-prefixed calls', () {
      expect(isUssdOrMmiCode('9876543210'), isFalse);
      expect(isUssdOrMmiCode('+919876543210'), isFalse);
      expect(isUssdOrMmiCode('198'), isFalse);
      expect(isUssdOrMmiCode('*679876543210'), isFalse);
      expect(isUssdOrMmiCode('*228'), isFalse);
      expect(isUssdOrMmiCode('*#'), isFalse);
      expect(isUssdOrMmiCode(''), isFalse);
    });
  });
}
