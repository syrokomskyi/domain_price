import 'endings_price_euro.dart' as default_price;
import 'simple_types.dart';

class DomainPrice {
  const DomainPrice(this.domain, {Map<String, int>? endingsPriceEuro})
      : assert(domain.length > 3, 'The full domain name should be set.'),
        _endingsPriceEuro = endingsPriceEuro ?? default_price.endingsPriceEuro;

  /// Full domain name: `OurName.TopLevelName`.
  final String domain;

  EndingsPriceEuro get endingsPriceEuro => _endingsPriceEuro;
  final EndingsPriceEuro _endingsPriceEuro;

  /// Estimated price by instantiated ending.
  /// -1 when ending not found in [endingsPriceEuro].
  ///
  /// Lookup is DNS case-insensitive, accepts one trailing root dot, and chooses
  /// the longest matching ending independent of table iteration order.
  int get endingPriceEuro {
    var canonicalDomain = domain.toLowerCase();
    if (canonicalDomain.endsWith('.')) {
      canonicalDomain =
          canonicalDomain.substring(0, canonicalDomain.length - 1);
    }

    String? longestEnding;
    var price = -1;
    for (final e in endingsPriceEuro.entries) {
      final ending = e.key.toLowerCase();
      if (canonicalDomain.endsWith('.$ending') &&
          (longestEnding == null || ending.length > longestEnding.length)) {
        longestEnding = ending;
        price = e.value;
      }
    }

    return price;
  }

  @override
  String toString() => domain;
}
