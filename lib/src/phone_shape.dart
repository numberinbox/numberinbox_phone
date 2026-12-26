/// True when [raw] is phone-shaped: trimmed, nonempty, containing only
/// digits with an optional single leading `+` plus phone formatting
/// (spaces, dashes, parentheses, dots), with at least one digit.
bool isPhoneShaped(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return false;
  if (!RegExp(r'^\+?[\d\s\-.()]+$').hasMatch(trimmed)) return false;
  return RegExp(r'\d').hasMatch(trimmed);
}
