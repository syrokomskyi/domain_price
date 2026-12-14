import 'package:domain_price/domain_price.dart';
import 'package:test/test.dart';

void main() {
  group('endingPrice', () {
    const name = 'mykind456932';

    test('price with existing ending domain name', () {
      expect(const DomainPrice('$name.academy').endingPriceEuro, 29);
      expect(const DomainPrice('$name.com').endingPriceEuro, 12);
      expect(const DomainPrice('$name.com.mx').endingPriceEuro, 19);
      expect(const DomainPrice('$name.zone').endingPriceEuro, 29);
      expect(
        const DomainPrice('$name.com.zone').endingPriceEuro,
        const DomainPrice('$name.zone').endingPriceEuro,
      );
    });

    test('canonicalizes DNS case and one trailing root dot', () {
      expect(const DomainPrice('MYKID.COM').endingPriceEuro, 12);
      expect(const DomainPrice('MyKid.Com.Mx').endingPriceEuro, 19);
      expect(const DomainPrice('mykid.com.').endingPriceEuro, 12);
      expect(const DomainPrice('mykid.com.mx.').endingPriceEuro, 19);
    });

    test('uses the longest matching ending independent of table order', () {
      const price = DomainPrice(
        'mykid.com.mx',
        endingsPriceEuro: {'mx': 38, 'com.mx': 19},
      );
      expect(price.endingPriceEuro, 19);

      const reversed = DomainPrice(
        'mykid.co.in',
        endingsPriceEuro: {'in': 12, 'co.in': 11},
      );
      expect(reversed.endingPriceEuro, 11);
    });

    test('price with non existing ending domain name', () {
      expect(const DomainPrice('$name.academy123').endingPriceEuro, -1);
      expect(const DomainPrice('$name.xxxcomnone').endingPriceEuro, -1);
      expect(const DomainPrice('$name.mypersonalzone').endingPriceEuro, -1);
    });
  });
}
