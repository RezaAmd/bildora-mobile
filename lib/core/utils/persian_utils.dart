class PersianUtils {
  PersianUtils._();

  static const Map<String, String> _persianDigits = {
    '0': '۰',
    '1': '۱',
    '2': '۲',
    '3': '۳',
    '4': '۴',
    '5': '۵',
    '6': '۶',
    '7': '۷',
    '8': '۸',
    '9': '۹',
  };

  static const Map<String, String> _englishDigits = {
    '۰': '0',
    '۱': '1',
    '۲': '2',
    '۳': '3',
    '۴': '4',
    '۵': '5',
    '۶': '6',
    '۷': '7',
    '۸': '8',
    '۹': '9',
  };

  /// Convert English digits to Persian
  static String toPersianDigits(String input) {
    String result = input;
    _persianDigits.forEach((english, persian) {
      result = result.replaceAll(english, persian);
    });
    return result;
  }

  /// Convert Persian digits to English
  static String toEnglishDigits(String input) {
    String result = input;
    _englishDigits.forEach((persian, english) {
      result = result.replaceAll(persian, english);
    });
    return result;
  }

  /// Format number with Persian digits and thousand separators
  /// Example: 4500000000 -> ۴,۵۰۰,۰۰۰,۰۰۰
  static String formatNumber(num number) {
    final parts = number.toString().split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : null;

    // Add thousand separators
    final buffer = StringBuffer();
    for (int i = 0; i < integerPart.length; i++) {
      if (i > 0 && (integerPart.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(integerPart[i]);
    }

    String result = buffer.toString();
    if (decimalPart != null) {
      result += '.$decimalPart';
    }

    return toPersianDigits(result);
  }

  /// Format currency in Rials
  /// Example: 4500000000 -> ۴,۵۰۰,۰۰۰,۰۰۰ ریال
  static String formatCurrency(num amount) {
    return '${formatNumber(amount)} ریال';
  }

  /// Format Unix timestamp to Persian date
  /// Requires shamsi_date package
  static String formatDate(int unixTimestamp) {
    // TODO: Implement with shamsi_date after adding dependency
    // For now, return placeholder
    final dateTime = DateTime.fromMillisecondsSinceEpoch(unixTimestamp * 1000);
    return toPersianDigits('${dateTime.year}/${dateTime.month}/${dateTime.day}');
  }

  /// Format phone number (Iranian format)
  /// Example: 09123456789 -> ۰۹۱۲-۳۴۵-۶۷۸۹
  static String formatPhoneNumber(String phone) {
    final cleaned = toEnglishDigits(phone).replaceAll(RegExp(r'\D'), '');
    if (cleaned.length == 11 && cleaned.startsWith('0')) {
      final formatted = '${cleaned.substring(0, 4)}-${cleaned.substring(4, 7)}-${cleaned.substring(7)}';
      return toPersianDigits(formatted);
    }
    return toPersianDigits(cleaned);
  }

  /// Validate Iranian mobile number
  static bool isValidMobileNumber(String phone) {
    final cleaned = toEnglishDigits(phone).replaceAll(RegExp(r'\D'), '');
    // Iranian mobile numbers: 09xxxxxxxxx (11 digits starting with 09)
    return RegExp(r'^09\d{9}$').hasMatch(cleaned);
  }
}
