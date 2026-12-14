final RegExp _secretCodeRegex = RegExp(r'^\*#\*#([0-9]+)#\*#\*$');
final RegExp _mmiOrUssdRegex = RegExp(r'^[#*][0-9*#+]+#$');

/// Returns true for USSD, MMI, and Android secret codes handled outside call history.
bool isUssdOrMmiCode(String raw) {
  final code = raw.trim();
  if (code.length < 3) return false;
  return _secretCodeRegex.hasMatch(code) || _mmiOrUssdRegex.hasMatch(code);
}
