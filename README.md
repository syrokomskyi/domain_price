[warpgogol®](https://warpgogol.com) · open engineering

Estimate domain registration prices in euro from a bundled table covering top-level and some second-level endings, with support for custom price tables.


[![Pub version](https://img.shields.io/pub/v/domain_price.svg)](https://pub.dev/packages/domain_price)
[![CI](https://github.com/syrokomskyi/domain_price/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/domain_price/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/domain_price)](https://pub.dev/packages/domain_price/score)

[pub.dev](https://pub.dev/packages/domain_price) | [API reference](https://pub.dev/documentation/domain_price/latest/) | [Repository](https://github.com/syrokomskyi/domain_price) | [License](https://github.com/syrokomskyi/domain_price/blob/master/LICENSE)

## Quick start

### AI-agent-assisted use

Copy one of these prompts into your coding agent. Each prompt is a single line in the source; the page wraps it visually, and copying still yields the complete prompt.

**Integrate the package into your project:**

> Add the Dart package `domain_price` to this project. Use `package:domain_price/domain_price.dart` and the package's price table API instead of handwritten price lookup logic. Create a minimal working example and make any required `pubspec.yaml` changes.

**Compare registration prices for candidate domains:**

> Estimate registration prices for a list of candidate domain names with `domain_price` in a Dart application. Look up each domain in the bundled euro price table, print the candidates sorted by price with unknown endings marked, and make any required project changes.

### Deterministic setup

Install the package:

```sh
dart pub add domain_price
```

Import it:

```dart
import 'package:domain_price/domain_price.dart';
```

Estimate the price of a domain ending:

```dart
const dp = DomainPrice('mykid.academy');
print('Price for `${dp.domain}` is ${dp.endingPriceEuro} euro.');
```

```text
Price for `mykid.academy` is 29 euro.
```

## Capability map

| Member | Kind | Description |
| --- | --- | --- |
| `DomainPrice` | class | Binds a full domain name to a price table and estimates its registration price. |
| `endingPriceEuro` | getter | Price in euro for the domain's ending, or `-1` when the ending is missing from the table. |
| `endingsPriceEuro` | constant map | The bundled per-ending euro prices, covering top-level and some second-level endings. |
| `DomainPrice` constructor parameter `endingsPriceEuro` | parameter | Injects a custom price table, replacing the bundled one. |

## Usage

The examples assume the import:

```dart
import 'package:domain_price/domain_price.dart';
```

### Price one domain

```dart
const dp = DomainPrice('mykid.academy');
print('Price for `${dp.domain}` is ${dp.endingPriceEuro} euro.');
```

```text
Price for `mykid.academy` is 29 euro.
```

The match runs on the domain ending, so second-level endings such as `co.uk` price differently from their parent when both are in the table. An ending missing from the table prices to `-1`.

### Custom price tables

```dart
final mine = DomainPrice('mykid.academy', endingsPriceEuro: {'academy': 19});
print(mine.endingPriceEuro);
```

```text
19
```

Pass your own `endingsPriceEuro` map when you track a registrar with different pricing. The bundled table originates from the maintainer's [price spreadsheet](https://docs.google.com/spreadsheets/d/12v_r3ntwXvEAPXaWXm57Po_h8JmXnwx5vuzXeMSl7CM), compiled from public registrar price lists.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Platform notes and limitations

The package is pure Dart, offline, and runs wherever the Dart SDK runs.

Prices are a static snapshot in euro compiled from public registrar price lists. Registrar pricing changes constantly and varies by registrar, promotions, renewal year, and currency; treat the estimate as orientation, not a quote. Endings missing from the table price to `-1`, which callers must handle.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

See [Dart CI](https://github.com/syrokomskyi/domain_price/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/domain_price/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/domain_price/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/domain_price/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/domain_price/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

[![fresher](https://img.shields.io/badge/maintained%20using-fresher-darkgreen.svg?style=for-the-badge)](https://github.com/syrokomskyi/fresher "Keeps Projects Up to Date")

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) · open engineering
