import 'dart:math' as math;

/// A single unit inside a category.
///
/// For every category except temperature, [factor] is the size of the unit in
/// the category's base unit (metre, kilogram, litre, ...). Temperature uses
/// [toBase] / [fromBase] because its scales are affine, not multiplicative.
class Unit {
  const Unit(this.id, this.name, this.symbol, {this.factor = 1.0});

  final String id;
  final String name;
  final String symbol;
  final double factor;

  double toBase(double value) => value * factor;
  double fromBase(double base) => base / factor;
}

/// Temperature is special-cased; the base scale is Celsius.
const Unit celsius = Unit('c', 'Celsius', '°C');
const Unit fahrenheit = Unit('f', 'Fahrenheit', '°F');
const Unit kelvin = Unit('k', 'Kelvin', 'K');

double temperatureToCelsius(Unit unit, double value) {
  switch (unit.id) {
    case 'f':
      return (value - 32.0) * 5.0 / 9.0;
    case 'k':
      return value - 273.15;
    default:
      return value;
  }
}

double temperatureFromCelsius(Unit unit, double celsiusValue) {
  switch (unit.id) {
    case 'f':
      return celsiusValue * 9.0 / 5.0 + 32.0;
    case 'k':
      return celsiusValue + 273.15;
    default:
      return celsiusValue;
  }
}

class UnitCategory {
  const UnitCategory({
    required this.id,
    required this.name,
    required this.blurb,
    required this.units,
    this.isTemperature = false,
  });

  final String id;
  final String name;
  final String blurb;
  final List<Unit> units;
  final bool isTemperature;

  /// Converts [value] from [from] to [to].
  double convert(double value, Unit from, Unit to) {
    if (isTemperature) {
      return temperatureFromCelsius(to, temperatureToCelsius(from, value));
    }
    return to.fromBase(from.toBase(value));
  }
}

const List<UnitCategory> categories = <UnitCategory>[
  UnitCategory(
    id: 'length',
    name: 'Length',
    blurb: 'Metres, feet, miles and more',
    units: <Unit>[
      Unit('m', 'Metre', 'm'),
      Unit('km', 'Kilometre', 'km', factor: 1000),
      Unit('cm', 'Centimetre', 'cm', factor: 0.01),
      Unit('mm', 'Millimetre', 'mm', factor: 0.001),
      Unit('um', 'Micrometre', 'µm', factor: 0.000001),
      Unit('mi', 'Mile', 'mi', factor: 1609.344),
      Unit('yd', 'Yard', 'yd', factor: 0.9144),
      Unit('ft', 'Foot', 'ft', factor: 0.3048),
      Unit('in', 'Inch', 'in', factor: 0.0254),
      Unit('nmi', 'Nautical mile', 'nmi', factor: 1852),
    ],
  ),
  UnitCategory(
    id: 'mass',
    name: 'Mass',
    blurb: 'Kilograms, pounds, ounces',
    units: <Unit>[
      Unit('kg', 'Kilogram', 'kg'),
      Unit('g', 'Gram', 'g', factor: 0.001),
      Unit('mg', 'Milligram', 'mg', factor: 0.000001),
      Unit('t', 'Metric ton', 't', factor: 1000),
      Unit('lb', 'Pound', 'lb', factor: 0.45359237),
      Unit('oz', 'Ounce', 'oz', factor: 0.028349523125),
      Unit('st', 'Stone', 'st', factor: 6.35029318),
    ],
  ),
  UnitCategory(
    id: 'temperature',
    name: 'Temperature',
    blurb: 'Celsius, Fahrenheit, Kelvin',
    isTemperature: true,
    units: <Unit>[celsius, fahrenheit, kelvin],
  ),
  UnitCategory(
    id: 'volume',
    name: 'Volume',
    blurb: 'Litres, gallons, cups',
    units: <Unit>[
      Unit('l', 'Litre', 'L'),
      Unit('ml', 'Millilitre', 'mL', factor: 0.001),
      Unit('m3', 'Cubic metre', 'm³', factor: 1000),
      Unit('cm3', 'Cubic centimetre', 'cm³', factor: 0.001),
      Unit('gal', 'US gallon', 'gal', factor: 3.785411784),
      Unit('qt', 'US quart', 'qt', factor: 0.946352946),
      Unit('pt', 'US pint', 'pt', factor: 0.473176473),
      Unit('cup', 'US cup', 'cup', factor: 0.2365882365),
      Unit('floz', 'US fluid ounce', 'fl oz', factor: 0.0295735295625),
      Unit('tbsp', 'US tablespoon', 'tbsp', factor: 0.01478676478125),
      Unit('tsp', 'US teaspoon', 'tsp', factor: 0.00492892159375),
      Unit('impgal', 'Imperial gallon', 'imp gal', factor: 4.54609),
      Unit('imppt', 'Imperial pint', 'imp pt', factor: 0.56826125),
    ],
  ),
  UnitCategory(
    id: 'area',
    name: 'Area',
    blurb: 'Square metres, acres, hectares',
    units: <Unit>[
      Unit('m2', 'Square metre', 'm²'),
      Unit('km2', 'Square kilometre', 'km²', factor: 1000000),
      Unit('cm2', 'Square centimetre', 'cm²', factor: 0.0001),
      Unit('ha', 'Hectare', 'ha', factor: 10000),
      Unit('acre', 'Acre', 'ac', factor: 4046.8564224),
      Unit('mi2', 'Square mile', 'mi²', factor: 2589988.110336),
      Unit('yd2', 'Square yard', 'yd²', factor: 0.83612736),
      Unit('ft2', 'Square foot', 'ft²', factor: 0.09290304),
      Unit('in2', 'Square inch', 'in²', factor: 0.00064516),
    ],
  ),
  UnitCategory(
    id: 'speed',
    name: 'Speed',
    blurb: 'km/h, mph, knots',
    units: <Unit>[
      Unit('ms', 'Metre per second', 'm/s'),
      Unit('kmh', 'Kilometre per hour', 'km/h', factor: 1 / 3.6),
      Unit('mph', 'Mile per hour', 'mph', factor: 0.44704),
      Unit('kn', 'Knot', 'kn', factor: 0.5144444444444445),
      Unit('fts', 'Foot per second', 'ft/s', factor: 0.3048),
    ],
  ),
  UnitCategory(
    id: 'time',
    name: 'Time',
    blurb: 'Seconds, hours, days',
    units: <Unit>[
      Unit('s', 'Second', 's'),
      Unit('ms', 'Millisecond', 'ms', factor: 0.001),
      Unit('min', 'Minute', 'min', factor: 60),
      Unit('h', 'Hour', 'h', factor: 3600),
      Unit('d', 'Day', 'd', factor: 86400),
      Unit('wk', 'Week', 'wk', factor: 604800),
      Unit('mo', 'Month (average)', 'mo', factor: 2629746),
      Unit('yr', 'Year (average)', 'yr', factor: 31556952),
    ],
  ),
  UnitCategory(
    id: 'data',
    name: 'Data',
    blurb: 'Bytes, KB, MB, GB',
    units: <Unit>[
      Unit('b', 'Bit', 'b', factor: 0.125),
      Unit('B', 'Byte', 'B'),
      Unit('kB', 'Kilobyte', 'kB', factor: 1000),
      Unit('MB', 'Megabyte', 'MB', factor: 1000000),
      Unit('GB', 'Gigabyte', 'GB', factor: 1000000000),
      Unit('TB', 'Terabyte', 'TB', factor: 1000000000000),
      Unit('KiB', 'Kibibyte', 'KiB', factor: 1024),
      Unit('MiB', 'Mebibyte', 'MiB', factor: 1048576),
      Unit('GiB', 'Gibibyte', 'GiB', factor: 1073741824),
      Unit('TiB', 'Tebibyte', 'TiB', factor: 1099511627776),
    ],
  ),
];

/// Default "from -> to" pair for each category.
const Map<String, List<int>> defaultPairs = <String, List<int>>{
  'length': <int>[0, 7], // metre -> foot
  'mass': <int>[0, 4], // kilogram -> pound
  'temperature': <int>[0, 1], // Celsius -> Fahrenheit
  'volume': <int>[0, 4], // litre -> US gallon
  'area': <int>[0, 7], // m² -> ft²
  'speed': <int>[1, 2], // km/h -> mph
  'time': <int>[3, 2], // hour -> minute
  'data': <int>[3, 4], // megabyte -> gigabyte
};

/// Parses user input. Returns null when the text is not a finite number.
double? parseInput(String text) {
  final trimmed = text.trim().replaceAll(',', '');
  if (trimmed.isEmpty) return null;
  final value = double.tryParse(trimmed);
  if (value == null || !value.isFinite) return null;
  return value;
}

/// Formats a converted value for display with sensible precision.
String formatValue(double value) {
  if (value.isNaN || value.isInfinite) return '—';
  if (value == 0) return '0';

  final magnitude = value.abs();
  if (magnitude >= 1e15 || magnitude < 1e-9) {
    final raw = value.toStringAsExponential(6);
    final parts = raw.split('e');
    var mantissa = parts[0];
    if (mantissa.contains('.')) {
      mantissa = mantissa.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    }
    final exponent = int.parse(parts[1]);
    return '${mantissa}e$exponent';
  }

  int decimals;
  if (magnitude >= 1e6) {
    decimals = 2;
  } else if (magnitude >= 1000) {
    decimals = 3;
  } else if (magnitude >= 1) {
    decimals = 6;
  } else {
    decimals = 9;
  }

  var text = value.toStringAsFixed(decimals);
  if (text.contains('.')) {
    text = text.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
  }
  return _groupThousands(text);
}

String _groupThousands(String text) {
  var sign = '';
  var body = text;
  if (body.startsWith('-')) {
    sign = '-';
    body = body.substring(1);
  }
  final dot = body.indexOf('.');
  final integerPart = dot == -1 ? body : body.substring(0, dot);
  final fraction = dot == -1 ? '' : body.substring(dot);
  final buffer = StringBuffer();
  for (var i = 0; i < integerPart.length; i++) {
    if (i > 0 && (integerPart.length - i) % 3 == 0) buffer.write(',');
    buffer.write(integerPart[i]);
  }
  return '$sign$buffer$fraction';
}

/// Rounds to a useful number of digits when showing a quick conversion table.
String compactValue(double value) {
  if (value == 0) return '0';
  final magnitude = value.abs();
  if (magnitude >= 1e12 || magnitude < 1e-6) {
    return formatValue(value);
  }
  final digits = magnitude >= 1000
      ? 2
      : magnitude >= 100
          ? 3
          : magnitude >= 1
              ? 4
              : 6;
  var text = value.toStringAsFixed(digits);
  if (text.contains('.')) {
    text = text.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
  }
  return _groupThousands(text);
}

/// Greatest common divisor helper used by tests for exact ratios.
int gcd(int a, int b) => b == 0 ? a : gcd(b, a % b);

/// Convenience for tests: relative error between two doubles.
double relativeError(double actual, double expected) {
  if (expected == 0) return actual == 0 ? 0 : double.infinity;
  return (actual - expected).abs() / math.max(1e-12, expected.abs());
}
