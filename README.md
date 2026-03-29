# coffeetrove

[![pub package](https://img.shields.io/pub/v/coffeetrove.svg)](https://pub.dev/packages/coffeetrove)

Coffee knowledge data and brewing utilities from [CoffeeTrove](https://coffeetrove.com). Reference catalogs for 13 coffee origins, 10 brewing methods, and 10 popular drinks, along with Golden Drop scoring, brew ratio calculation, and caffeine estimation. Built for Dart and Flutter projects that work with coffee data.

## Installation

```yaml
dependencies:
  coffeetrove: ^0.1.1
```

Or install from the command line:

```bash
dart pub add coffeetrove
```

## Quick Start

```dart
import 'package:coffeetrove/coffeetrove.dart';

void main() {
  // Look up a coffee origin
  final ethiopia = findOrigin('ethiopia');
  print(ethiopia?.notes); // [fruity, floral, wine-like]
  print(ethiopia?.altitude); // 1500-2200m

  // Filter origins by region
  final african = originsByRegion('Africa');
  for (final origin in african) {
    print('${origin.name}: ${origin.notes.join(", ")}');
  }
  // Ethiopia: fruity, floral, wine-like
  // Kenya: bright, berry, citrus
  // Yemen: wine-like, complex, dried fruit
  // Rwanda: citrus, floral, tea-like
}
```

### Brew Ratio Calculator

```dart
import 'package:coffeetrove/coffeetrove.dart';

void main() {
  // Pour over: 18g coffee at 1:16 ratio
  final water = brewWater(18, ratio: '1:16');
  print('${water}ml'); // 288.0ml

  // Espresso: 18g at 1:2
  final espresso = brewWater(18, ratio: '1:2');
  print('${espresso}ml'); // 36.0ml

  // Caffeine estimation
  print(estimateCaffeine('cold-brew'));        // 200
  print(estimateCaffeine('latte', shots: 2));  // 126
  print(estimateCaffeine('espresso'));          // 63
}
```

### Golden Drop Scoring

The Golden Drop score rates cafes on data completeness and independence. The system powers the scoring across 440,000+ cafe listings on CoffeeTrove.

```dart
import 'package:coffeetrove/coffeetrove.dart';

void main() {
  final score = goldenDropScore(
    rating: 4.6,
    reviewCount: 350,
    hasPhotos: true,
    hasHours: true,
    hasWebsite: true,
    hasPhone: true,
    chainType: null, // independent cafe gets +10 bonus
  );

  print(score);               // 75
  print(scoreTierLabel(score)); // Great
}
```

### Browsing Methods and Drinks

```dart
import 'package:coffeetrove/coffeetrove.dart';

void main() {
  // Beginner-friendly brewing methods
  final easy = methodsByDifficulty('beginner');
  for (final m in easy) {
    print('${m.name} - ${m.grind} grind, ${m.brewTime}');
  }
  // French Press - coarse grind, 4min
  // AeroPress - medium-fine grind, 1-2min
  // Moka Pot - fine grind, 4-5min
  // Cold Brew - coarse grind, 12-24h

  // Hot vs cold drinks
  final cold = drinksByTemperature('cold');
  print(cold.map((d) => d.name).toList());
  // [Cold Brew, Iced Latte]
}
```

## Available Data

The catalogs cover 13 producing countries across Africa, Central and South America, and Asia, each with tasting notes and altitude ranges. Ten brewing methods include grind size, brew time, water ratio, and difficulty level. Ten drinks carry caffeine estimates for single-shot servings. The Golden Drop scoring algorithm mirrors the system used on the live CoffeeTrove platform to rank over 440,000 cafes worldwide using data completeness signals and an independence bonus for non-chain locations.

## Links

- Website: [https://coffeetrove.com](https://coffeetrove.com)
- Repository: [https://github.com/arnaudleroy-studio/coffeetrove-dart](https://github.com/arnaudleroy-studio/coffeetrove-dart)

## License

MIT. See [LICENSE](LICENSE) for details.
