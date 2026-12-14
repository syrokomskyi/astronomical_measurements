import 'package:astronomical_measurements/astronomical_measurements.dart';
import 'package:test/test.dart';

void main() {
  group('Unit', () {
    test('convertTo() from upper to lower', () {
      final a = Unit.kilometre(1);
      expectUnitClose(a.toMetre, Unit.metre(1000));
      expectUnitClose(a.toCentimetre, Unit.centimetre(1000 * 100));
      expectUnitClose(a.toMillimetre, Unit.millimetre(1000 * 100 * 10));
    });

    test('convertTo() from lower to upper', () {
      final a = Unit.kilometre(149597870.7);
      expectUnitClose(
        a.toKilometre,
        a,
      );
      expectUnitClose(
        a.toAstronomicalUnit,
        Unit.astronomicalUnit(1),
      );
      expectUnitClose(
        a.toLightYear,
        Unit.lightYear(1 / 63241.1),
      );
      expectUnitClose(
        a.toParsec,
        Unit.parsec(1 / 63241.1 / 3.26156377716),
      );
      expectUnitClose(
        a.toKiloparsec,
        Unit.kiloparsec(1 / 63241.1 / 3.26156377716 / 1000),
      );
      expectUnitClose(
        a.toMegaparsec,
        Unit.megaparsec(1 / 63241.1 / 3.26156377716 / 1000 / 1000),
      );
      expectUnitClose(
        a.toGigaparsec,
        Unit.gigaparsec(1 / 63241.1 / 3.26156377716 / 1000 / 1000 / 1000),
      );
    });

    test('convertTo() from upper to lower', () {
      final a = Unit.gigaparsec(1);
      expectUnitClose(
        a.toGigaparsec,
        a,
      );
      expectUnitClose(
        a.toMegaparsec,
        Unit.megaparsec(1 * 1000),
      );
      expectUnitClose(
        a.toKiloparsec,
        Unit.kiloparsec(1 * 1000 * 1000),
      );
      expectUnitClose(
        a.toParsec,
        Unit.parsec(1 * 1000 * 1000 * 1000),
      );
      expectUnitClose(
        a.toLightYear,
        Unit.lightYear(1 * 1000 * 1000 * 1000 * 3.26156377716),
      );
      expectUnitClose(
        a.toAstronomicalUnit,
        Unit.astronomicalUnit(1 * 1000 * 1000 * 1000 * 3.26156377716 * 63241.1),
      );
      expectUnitClose(
        a.toKilometre,
        Unit.kilometre(
            1 * 1000 * 1000 * 1000 * 3.26156377716 * 63241.1 * 149597870.7),
      );
      expectUnitClose(
        a.toMetre,
        Unit.metre(1 *
            1000 *
            1000 *
            1000 *
            3.26156377716 *
            63241.1 *
            149597870.7 *
            1000),
      );
      expectUnitClose(
        a.toCentimetre,
        Unit.centimetre(1 *
            1000 *
            1000 *
            1000 *
            3.26156377716 *
            63241.1 *
            149597870.7 *
            1000 *
            100),
      );
      expectUnitClose(
        a.toMillimetre,
        Unit.millimetre(1 *
            1000 *
            1000 *
            1000 *
            3.26156377716 *
            63241.1 *
            149597870.7 *
            1000 *
            100 *
            10),
      );
    });

    test('equality is exact, symmetric, and hash-compatible', () {
      final kilometre = Unit.kilometre(1);
      final same = Unit.kilometre(1);
      final metre = Unit.metre(1000);

      expect(kilometre, same);
      expect(kilometre.hashCode, same.hashCode);
      expect(kilometre == metre, isFalse);
      expect(kilometre == (1 as dynamic), isFalse);

      const coarse = Unit(1.23456, UnitType.kilometre, equalsDigits: 2);
      const precise = Unit(1.23456, UnitType.kilometre, equalsDigits: 19);
      expect(coarse == precise, isTrue);
      expect(precise == coarse, isTrue);
      expect(coarse.hashCode, precise.hashCode);
    });

    test('round uses equalsDigits when decimal places are omitted', () {
      const unit = Unit(1.234, UnitType.kilometre, equalsDigits: 2);

      expect(unit.round().value, closeTo(1.23, 1e-12));
      expect(unit.roundValue(), closeTo(1.23, 1e-12));
      expect(unit.round(0).value, 1.0);
      expect(unit.roundValue(0), 1.0);
    });

    test('operator +(other)', () {
      final a = Unit.kilometre(1);
      final b = Unit.metre(100);
      expect(a + b, Unit.kilometre(1.100));
      expect(b + a, Unit.metre(1100));
    });

    test('operator -(other)', () {
      final a = Unit.kilometre(1);
      final b = Unit.metre(100);
      expect(a - b, Unit.kilometre(0.900));
      expect(b - a, Unit.metre(-900));
    });

    test('operator -()', () {
      final a = Unit.kilometre(-1000);
      expect(-a, Unit.kilometre(1000));
    });
  });
}

void expectUnitClose(Unit actual, Unit expected) {
  expect(actual.type, expected.type);
  final tolerance = expected.value == 0 ? 1e-12 : expected.value.abs() * 1e-12;
  expect(actual.value, closeTo(expected.value, tolerance));
}
