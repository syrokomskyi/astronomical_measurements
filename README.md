[warpgogol®](https://warpgogol.com) · open engineering

Keep and convert astronomical distances in Dart: one `Unit` type carrying a value and scale — from millimetres to gigaparsecs — with exact-ratio conversions and type-safe equality.


[![Pub version](https://img.shields.io/pub/v/astronomical_measurements.svg)](https://pub.dev/packages/astronomical_measurements)
[![CI](https://github.com/syrokomskyi/astronomical_measurements/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/astronomical_measurements/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/astronomical_measurements)](https://pub.dev/packages/astronomical_measurements/score)

[pub.dev](https://pub.dev/packages/astronomical_measurements) | [API reference](https://pub.dev/documentation/astronomical_measurements/latest/) | [Repository](https://github.com/syrokomskyi/astronomical_measurements) | [License](https://github.com/syrokomskyi/astronomical_measurements/blob/master/LICENSE)

## Quick start

### AI-agent-assisted use

Copy one of these prompts into your coding agent. Each prompt is a single line in the source; the page wraps it visually, and copying still yields the complete prompt.

**Integrate the package into your project:**

> Add the Dart package `astronomical_measurements` to this project. Use `package:astronomical_measurements/astronomical_measurements.dart` and the package's `Unit` type instead of handwritten conversion factors. Create a minimal working example and make any required `pubspec.yaml` changes.

**Convert interplanetary distances for a visualization:**

> Convert a list of planetary distances given in astronomical units into kilometres and light years with `astronomical_measurements` in a Dart application. Print a small conversion table, and make any required project changes.

### Deterministic setup

Install the package:

```sh
dart pub add astronomical_measurements
```

Import it:

```dart
import 'package:astronomical_measurements/astronomical_measurements.dart';
```

Convert one distance across scales:

```dart
final u = Unit.parsec(12);
print('$u = ${u.toLightYear} = ${u.toKilometre}');
```

```text
12.0 pc = 39.138765325920005 ly = 370281443951481.56 km
```

## Capability map

One `Unit` type combines a `double` value with a `UnitType`; conversions walk exact ratios between adjacent scales. `Distance` keeps a compound multi-scale value.

| Member | Kind | Description |
| --- | --- | --- |
| `Unit` | class | Immutable value-type pair. Equality compares value and type exactly. |
| `Unit.gigaparsec` … `Unit.millimetre` | factories | Construct a distance in a supported scale. |
| `toGigaparsec` … `toMillimetre` | getters | Convert to another scale through exact chained ratios. |
| `convertTo` | method | The general conversion behind the getters. |
| `+`, `-` | operators | Add or subtract another `Unit` — auto-converted to the left scale — or a plain number. |
| `round` / `floor` / `ceil` family | methods | Rounding in the current scale; `equalsDigits` controls default decimal places. |
| `nepper` | method | Ratio of this value to another unit converted into the same scale. |
| `Distance` | class | Compound distance keeping several scales at once, with `+`, `-`, and negation; zero components drop out. |
| `UnitType` | enum | Every supported scale with its symbol and ratio to the next larger one. |

Supported constructible scales, largest to smallest: gigaparsec, megaparsec, kiloparsec, parsec, light year, astronomical unit, kilometre, metre, centimetre, millimetre. The enum carries additional intermediate scales (million, thousand, and hundred astronomical units and kilometres) that conversions chain through.

## Usage

The examples assume the import:

```dart
import 'package:astronomical_measurements/astronomical_measurements.dart';
```

### Convert across scales

```dart
final u = Unit.parsec(12);
print('$u = ${u.toLightYear} = ${u.toKilometre}');
```

```text
12.0 pc = 39.138765325920005 ly = 370281443951481.56 km
```

### Arithmetic with mixed scales

```dart
final sum = Unit.lightYear(1) + Unit.parsec(1);
print(sum);
```

```text
4.26156377716 ly
```

The right operand converts into the scale of the left operand before the operation.

### Compound distances

```dart
final d = Distance.lightYears(3) + Distance.parsecs(2);
print(d);
```

```text
2.0 pc 3.0 ly
```

A `Distance` keeps each scale as its own component — useful when the input naturally arrives in mixed units.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Platform notes and limitations

The package is pure Dart, offline, and runs wherever the Dart SDK runs.

Values are doubles, so conversions accumulate floating-point error across long chains — the light-year-to-parsec ratio is itself a defined constant, not an exact one. `equalsDigits` only affects explicit rounding helpers, not equality: two units are equal when their value and type match exactly.

Only distance scales exist today.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

See [Dart CI](https://github.com/syrokomskyi/astronomical_measurements/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/astronomical_measurements/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/astronomical_measurements/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/astronomical_measurements/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/astronomical_measurements/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

[![fresher](https://img.shields.io/badge/maintained%20using-fresher-darkgreen.svg?style=for-the-badge)](https://github.com/syrokomskyi/fresher "Keeps Projects Up to Date")

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) · open engineering
