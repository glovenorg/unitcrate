import 'package:flutter_test/flutter_test.dart';
import 'package:unitcrate/units.dart';

UnitCategory category(String id) => categories.firstWhere((UnitCategory c) => c.id == id);
Unit unit(String categoryId, String unitId) =>
    category(categoryId).units.firstWhere((Unit u) => u.id == unitId);

void main() {
  group('length', () {
    test('metres to feet', () {
      expect(category('length').convert(1, unit('length', 'm'), unit('length', 'ft')),
          closeTo(3.280839895, 1e-9));
    });

    test('one mile is 5280 feet', () {
      expect(category('length').convert(1, unit('length', 'mi'), unit('length', 'ft')),
          closeTo(5280, 1e-9));
    });

    test('round trip is stable', () {
      final length = category('length');
      final value = length.convert(123.456, unit('length', 'km'), unit('length', 'in'));
      expect(length.convert(value, unit('length', 'in'), unit('length', 'km')),
          closeTo(123.456, 1e-9));
    });
  });

  group('mass', () {
    test('kilograms to pounds', () {
      expect(category('mass').convert(1, unit('mass', 'kg'), unit('mass', 'lb')),
          closeTo(2.2046226218487757, 1e-9));
    });

    test('metric ton to grams', () {
      expect(category('mass').convert(1, unit('mass', 't'), unit('mass', 'g')),
          closeTo(1000000, 1e-6));
    });
  });

  group('temperature', () {
    test('freezing and boiling point', () {
      final temp = category('temperature');
      expect(temp.convert(0, celsius, fahrenheit), closeTo(32, 1e-9));
      expect(temp.convert(100, celsius, fahrenheit), closeTo(212, 1e-9));
    });

    test('minus forty is the same in Celsius and Fahrenheit', () {
      expect(category('temperature').convert(-40, celsius, fahrenheit), closeTo(-40, 1e-9));
    });

    test('kelvin conversion', () {
      final temp = category('temperature');
      expect(temp.convert(0, celsius, kelvin), closeTo(273.15, 1e-9));
      expect(temp.convert(273.15, kelvin, celsius), closeTo(0, 1e-9));
    });
  });

  group('volume and data', () {
    test('US gallon to litres', () {
      expect(category('volume').convert(1, unit('volume', 'gal'), unit('volume', 'l')),
          closeTo(3.785411784, 1e-12));
    });

    test('megabyte to kilobyte is decimal', () {
      expect(category('data').convert(1, unit('data', 'MB'), unit('data', 'kB')),
          closeTo(1000, 1e-9));
    });

    test('mebibyte to bytes is binary', () {
      expect(category('data').convert(1, unit('data', 'MiB'), unit('data', 'B')),
          closeTo(1048576, 1e-9));
    });

    test('byte to bit', () {
      expect(category('data').convert(1, unit('data', 'B'), unit('data', 'b')),
          closeTo(8, 1e-9));
    });
  });

  group('formatting', () {
    test('groups thousands', () {
      expect(formatValue(1000), '1,000');
      expect(formatValue(1234.5), '1,234.5');
      expect(formatValue(-1234.5), '-1,234.5');
      expect(formatValue(0), '0');
    });

    test('trims trailing zeros', () {
      expect(formatValue(3.280839895), '3.28084');
      expect(formatValue(0.000001), '0.000001');
    });

    test('scientific notation for extremes', () {
      expect(formatValue(1e16), '1e16');
      expect(formatValue(1e-10), '1e-10');
    });
  });

  group('parsing', () {
    test('accepts separators and whitespace', () {
      expect(parseInput(' 1,234.5 '), closeTo(1234.5, 1e-9));
      expect(parseInput('2.5'), closeTo(2.5, 1e-9));
      expect(parseInput('-7'), closeTo(-7, 1e-9));
    });

    test('rejects empty and malformed input', () {
      expect(parseInput(''), isNull);
      expect(parseInput('   '), isNull);
      expect(parseInput('abc'), isNull);
      expect(parseInput('1.2.3'), isNull);
    });
  });
}
