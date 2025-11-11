String toFixedOneDigit(double value) {
  final oneDecimal = (value * 10).round() / 10;
  final s = oneDecimal.toStringAsFixed(1);
  if (s.endsWith('.0')) return s.substring(0, s.length - 2);
  return s;
}

String formatImageSize(int bytes) {
  const int oneKb = 1024;
  const int oneMb = oneKb * 1024;
  const int oneGb = oneMb * 1024;
  switch (bytes) {
    case < oneKb:
      return bytes.toString();
    case < oneMb:
      return '${toFixedOneDigit(bytes / oneKb)}K';
    case < oneGb:
      return '${toFixedOneDigit(bytes / oneMb)}M';
    default:
      return '${toFixedOneDigit(bytes / oneGb)}GB';
  }
}
