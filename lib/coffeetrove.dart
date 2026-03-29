/// CoffeeTrove - Coffee knowledge data and utilities.
///
/// Reference catalogs for coffee origins, brewing methods, bean varieties,
/// and drinks. Includes Golden Drop scoring, brew ratio calculation,
/// and caffeine estimation.
///
/// See https://coffeetrove.com for the full platform.
library coffeetrove;

/// Current library version.
const String version = '0.1.1';

/// Base URL for the CoffeeTrove platform.
const String baseUrl = 'https://coffeetrove.com';

// ---------------------------------------------------------------------------
// Data models
// ---------------------------------------------------------------------------

/// A coffee-producing origin (country or region).
class Origin {
  /// URL-safe slug.
  final String slug;

  /// Display name.
  final String name;

  /// Geographic region (Africa, Central America, South America, Asia).
  final String region;

  /// Characteristic tasting notes.
  final List<String> notes;

  /// Typical growing altitude range.
  final String altitude;

  const Origin({
    required this.slug,
    required this.name,
    required this.region,
    required this.notes,
    required this.altitude,
  });

  @override
  String toString() => 'Origin($name, $region)';
}

/// A coffee brewing method.
class BrewMethod {
  final String slug;
  final String name;
  final String grind;
  final String brewTime;
  final String ratio;
  final String difficulty;

  const BrewMethod({
    required this.slug,
    required this.name,
    required this.grind,
    required this.brewTime,
    required this.ratio,
    required this.difficulty,
  });

  @override
  String toString() => 'BrewMethod($name)';
}

/// A coffee drink.
class Drink {
  final String slug;
  final String name;
  final bool hasMilk;
  final String temperature;
  final int caffeineEstimateMg;

  const Drink({
    required this.slug,
    required this.name,
    required this.hasMilk,
    required this.temperature,
    required this.caffeineEstimateMg,
  });

  @override
  String toString() => 'Drink($name)';
}

// ---------------------------------------------------------------------------
// Reference catalogs
// ---------------------------------------------------------------------------

/// All coffee origins indexed in CoffeeTrove.
const List<Origin> origins = [
  Origin(slug: 'ethiopia', name: 'Ethiopia', region: 'Africa', notes: ['fruity', 'floral', 'wine-like'], altitude: '1500-2200m'),
  Origin(slug: 'colombia', name: 'Colombia', region: 'South America', notes: ['nutty', 'caramel', 'balanced'], altitude: '1200-2000m'),
  Origin(slug: 'brazil', name: 'Brazil', region: 'South America', notes: ['chocolate', 'nutty', 'low acidity'], altitude: '800-1400m'),
  Origin(slug: 'kenya', name: 'Kenya', region: 'Africa', notes: ['bright', 'berry', 'citrus'], altitude: '1400-2000m'),
  Origin(slug: 'guatemala', name: 'Guatemala', region: 'Central America', notes: ['chocolate', 'spice', 'full body'], altitude: '1300-1800m'),
  Origin(slug: 'costa-rica', name: 'Costa Rica', region: 'Central America', notes: ['honey', 'citrus', 'clean'], altitude: '1200-1700m'),
  Origin(slug: 'indonesia', name: 'Indonesia', region: 'Asia', notes: ['earthy', 'herbal', 'full body'], altitude: '900-1500m'),
  Origin(slug: 'vietnam', name: 'Vietnam', region: 'Asia', notes: ['bold', 'chocolatey', 'robust'], altitude: '500-1500m'),
  Origin(slug: 'jamaica', name: 'Jamaica', region: 'Central America', notes: ['mild', 'sweet', 'floral'], altitude: '900-1500m'),
  Origin(slug: 'yemen', name: 'Yemen', region: 'Africa', notes: ['wine-like', 'complex', 'dried fruit'], altitude: '1500-2500m'),
  Origin(slug: 'hawaii', name: 'Hawaii', region: 'North America', notes: ['smooth', 'nutty', 'bright'], altitude: '200-800m'),
  Origin(slug: 'peru', name: 'Peru', region: 'South America', notes: ['mild', 'floral', 'sweet'], altitude: '1200-1800m'),
  Origin(slug: 'rwanda', name: 'Rwanda', region: 'Africa', notes: ['citrus', 'floral', 'tea-like'], altitude: '1400-2000m'),
];

/// All brewing methods.
const List<BrewMethod> methods = [
  BrewMethod(slug: 'espresso', name: 'Espresso', grind: 'fine', brewTime: '25-30s', ratio: '1:2', difficulty: 'intermediate'),
  BrewMethod(slug: 'pour-over', name: 'Pour Over', grind: 'medium', brewTime: '3-4min', ratio: '1:16', difficulty: 'intermediate'),
  BrewMethod(slug: 'french-press', name: 'French Press', grind: 'coarse', brewTime: '4min', ratio: '1:15', difficulty: 'beginner'),
  BrewMethod(slug: 'aeropress', name: 'AeroPress', grind: 'medium-fine', brewTime: '1-2min', ratio: '1:12', difficulty: 'beginner'),
  BrewMethod(slug: 'moka-pot', name: 'Moka Pot', grind: 'fine', brewTime: '4-5min', ratio: '1:7', difficulty: 'beginner'),
  BrewMethod(slug: 'cold-brew', name: 'Cold Brew', grind: 'coarse', brewTime: '12-24h', ratio: '1:8', difficulty: 'beginner'),
  BrewMethod(slug: 'turkish', name: 'Turkish', grind: 'extra-fine', brewTime: '3-4min', ratio: '1:10', difficulty: 'advanced'),
  BrewMethod(slug: 'chemex', name: 'Chemex', grind: 'medium-coarse', brewTime: '4-5min', ratio: '1:16', difficulty: 'intermediate'),
  BrewMethod(slug: 'v60', name: 'V60', grind: 'medium', brewTime: '2:30-3min', ratio: '1:15', difficulty: 'intermediate'),
  BrewMethod(slug: 'siphon', name: 'Siphon', grind: 'medium', brewTime: '3-5min', ratio: '1:14', difficulty: 'advanced'),
];

/// All coffee drinks.
const List<Drink> drinks = [
  Drink(slug: 'espresso', name: 'Espresso', hasMilk: false, temperature: 'hot', caffeineEstimateMg: 63),
  Drink(slug: 'americano', name: 'Americano', hasMilk: false, temperature: 'hot', caffeineEstimateMg: 63),
  Drink(slug: 'latte', name: 'Latte', hasMilk: true, temperature: 'hot', caffeineEstimateMg: 63),
  Drink(slug: 'cappuccino', name: 'Cappuccino', hasMilk: true, temperature: 'hot', caffeineEstimateMg: 63),
  Drink(slug: 'flat-white', name: 'Flat White', hasMilk: true, temperature: 'hot', caffeineEstimateMg: 126),
  Drink(slug: 'mocha', name: 'Mocha', hasMilk: true, temperature: 'hot', caffeineEstimateMg: 63),
  Drink(slug: 'cortado', name: 'Cortado', hasMilk: true, temperature: 'hot', caffeineEstimateMg: 63),
  Drink(slug: 'cold-brew', name: 'Cold Brew', hasMilk: false, temperature: 'cold', caffeineEstimateMg: 200),
  Drink(slug: 'iced-latte', name: 'Iced Latte', hasMilk: true, temperature: 'cold', caffeineEstimateMg: 63),
  Drink(slug: 'affogato', name: 'Affogato', hasMilk: false, temperature: 'hot', caffeineEstimateMg: 63),
];

// ---------------------------------------------------------------------------
// Scoring
// ---------------------------------------------------------------------------

/// Score tier thresholds for the Golden Drop scoring system.
const Map<String, int> scoreTiers = {
  'Exceptional': 90,
  'Outstanding': 80,
  'Great': 70,
  'Good': 55,
  'Common': 0,
};

/// Calculates a Golden Drop score for a cafe based on data completeness.
///
/// The score is computed from the [rating], [reviewCount], and a set of
/// boolean flags indicating whether the listing has photos, hours, a website,
/// and phone number. The [chainType] parameter adjusts the score for
/// independent cafes (bonus) vs chain locations.
int goldenDropScore({
  required double rating,
  required int reviewCount,
  required bool hasPhotos,
  required bool hasHours,
  required bool hasWebsite,
  required bool hasPhone,
  String? chainType,
}) {
  var score = 0;
  score += (rating * 8).round();
  score += reviewCount.clamp(0, 500) ~/ 50;
  if (hasPhotos) score += 5;
  if (hasHours) score += 5;
  if (hasWebsite) score += 5;
  if (hasPhone) score += 3;
  if (chainType == null) score += 10; // independent bonus
  return score.clamp(0, 100);
}

/// Returns the tier label for a given [score].
String scoreTierLabel(int score) {
  for (final entry in scoreTiers.entries) {
    if (score >= entry.value) return entry.key;
  }
  return 'Common';
}

// ---------------------------------------------------------------------------
// Calculators
// ---------------------------------------------------------------------------

/// Calculates the water needed in milliliters given [coffeeGrams] and a
/// [ratio] string like `"1:16"`.
double brewWater(double coffeeGrams, {String ratio = '1:16'}) {
  final parts = ratio.split(':');
  final multiplier = double.parse(parts[1]) / double.parse(parts[0]);
  return coffeeGrams * multiplier;
}

/// Estimates caffeine in milligrams for a given [drinkSlug].
///
/// An optional [shots] multiplier scales the base caffeine value.
int estimateCaffeine(String drinkSlug, {int shots = 1}) {
  final drink = drinks.where((d) => d.slug == drinkSlug).firstOrNull;
  if (drink == null) return 0;
  return drink.caffeineEstimateMg * shots;
}

// ---------------------------------------------------------------------------
// Lookups
// ---------------------------------------------------------------------------

/// Finds an origin by its [slug], or returns `null`.
Origin? findOrigin(String slug) =>
    origins.where((o) => o.slug == slug).firstOrNull;

/// Finds a brewing method by its [slug], or returns `null`.
BrewMethod? findMethod(String slug) =>
    methods.where((m) => m.slug == slug).firstOrNull;

/// Finds a drink by its [slug], or returns `null`.
Drink? findDrink(String slug) =>
    drinks.where((d) => d.slug == slug).firstOrNull;

/// Returns all origins in the given [region].
List<Origin> originsByRegion(String region) =>
    origins.where((o) => o.region == region).toList();

/// Returns all brewing methods matching the given [difficulty] level.
List<BrewMethod> methodsByDifficulty(String difficulty) =>
    methods.where((m) => m.difficulty == difficulty).toList();

/// Returns all drinks matching the given [temperature] (hot or cold).
List<Drink> drinksByTemperature(String temperature) =>
    drinks.where((d) => d.temperature == temperature).toList();
