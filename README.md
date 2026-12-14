[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/domain_price/master/images/warpgogol-mark.png) open engineering

Estimate domain registration prices in euro from a bundled table covering top-level and some second-level endings, with support for custom price tables.


API fingerprint:

```dart
const price = DomainPrice('mykid.academy');
final euros = price.endingPriceEuro;
final custom = DomainPrice('example.dev', endingsPriceEuro: {'dev': 12});
```

[![Pub version](https://img.shields.io/pub/v/domain_price.svg)](https://pub.dev/packages/domain_price)
[![CI](https://github.com/syrokomskyi/domain_price/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/domain_price/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/domain_price)](https://pub.dev/packages/domain_price/score)

[pub.dev](https://pub.dev/packages/domain_price) | [API reference](https://pub.dev/documentation/domain_price/latest/) | [Repository](https://github.com/syrokomskyi/domain_price) | [License](https://github.com/syrokomskyi/domain_price/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `domain_price` to this project.

Inspect the installed package version and public API. Use `package:domain_price/domain_price.dart` and the package's price table API instead of handwritten price lookup logic while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Compare registration prices for candidate domains:**

```text
Estimate registration prices for a list of candidate domain names with `domain_price` in a Dart application.

Look up each domain in the bundled euro price table, print the candidates sorted by price, and mark unknown endings explicitly.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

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

The longest matching ending wins independent of table order, so second-level endings such as `co.uk` price differently from their parent when both are in the table. Lookup follows DNS case-insensitivity and accepts one trailing root dot (`mykid.COM.` prices like `mykid.com`). Table keys are lowercase ASCII endings; internationalized names must already be punycode-encoded. An ending missing from the table prices to `-1`.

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

## Contracts and limitations

The package is pure Dart, offline, and runs wherever the Dart SDK runs.

Prices are a static snapshot in euro compiled from public registrar price lists. Registrar pricing changes constantly and varies by registrar, promotions, renewal year, and currency; treat the estimate as orientation, not a quote. Endings missing from the table price to `-1`, which callers must handle.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/domain_price/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/domain_price/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/domain_price/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/domain_price/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/domain_price/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/domain_price/master/images/warpgogol-mark.png) open engineering
