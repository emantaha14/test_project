/// Lightweight country data used by the phone-number country picker.
///
/// Kept dependency-free: the flag is derived from the ISO code as a Unicode
/// emoji (pair of regional-indicator symbols), so no asset bundle is needed.
class Country {
  final String name;

  /// ISO 3166-1 alpha-2 code, e.g. "EG".
  final String isoCode;

  /// International dialing code, including the leading "+", e.g. "+20".
  final String dialCode;

  const Country({
    required this.name,
    required this.isoCode,
    required this.dialCode,
  });

  /// Emoji flag built from the ISO code (e.g. "EG" -> 🇪🇬).
  String get flag {
    if (isoCode.length != 2) return '';
    const base = 0x1F1E6; // Regional Indicator Symbol Letter A
    final upper = isoCode.toUpperCase();
    return String.fromCharCode(base + (upper.codeUnitAt(0) - 0x41)) +
        String.fromCharCode(base + (upper.codeUnitAt(1) - 0x41));
  }
}

/// Default selection for new sign-ups (this is primarily an Egyptian audience).
const Country kDefaultCountry =
    Country(name: 'Egypt', isoCode: 'EG', dialCode: '+20');

/// Curated list of countries with their dialing codes, ordered by name.
const List<Country> kCountries = [
  Country(name: 'Afghanistan', isoCode: 'AF', dialCode: '+93'),
  Country(name: 'Albania', isoCode: 'AL', dialCode: '+355'),
  Country(name: 'Algeria', isoCode: 'DZ', dialCode: '+213'),
  Country(name: 'Argentina', isoCode: 'AR', dialCode: '+54'),
  Country(name: 'Australia', isoCode: 'AU', dialCode: '+61'),
  Country(name: 'Austria', isoCode: 'AT', dialCode: '+43'),
  Country(name: 'Bahrain', isoCode: 'BH', dialCode: '+973'),
  Country(name: 'Bangladesh', isoCode: 'BD', dialCode: '+880'),
  Country(name: 'Belgium', isoCode: 'BE', dialCode: '+32'),
  Country(name: 'Brazil', isoCode: 'BR', dialCode: '+55'),
  Country(name: 'Canada', isoCode: 'CA', dialCode: '+1'),
  Country(name: 'China', isoCode: 'CN', dialCode: '+86'),
  Country(name: 'Denmark', isoCode: 'DK', dialCode: '+45'),
  Country(name: 'Egypt', isoCode: 'EG', dialCode: '+20'),
  Country(name: 'Finland', isoCode: 'FI', dialCode: '+358'),
  Country(name: 'France', isoCode: 'FR', dialCode: '+33'),
  Country(name: 'Germany', isoCode: 'DE', dialCode: '+49'),
  Country(name: 'Greece', isoCode: 'GR', dialCode: '+30'),
  Country(name: 'India', isoCode: 'IN', dialCode: '+91'),
  Country(name: 'Indonesia', isoCode: 'ID', dialCode: '+62'),
  Country(name: 'Iraq', isoCode: 'IQ', dialCode: '+964'),
  Country(name: 'Ireland', isoCode: 'IE', dialCode: '+353'),
  Country(name: 'Italy', isoCode: 'IT', dialCode: '+39'),
  Country(name: 'Japan', isoCode: 'JP', dialCode: '+81'),
  Country(name: 'Jordan', isoCode: 'JO', dialCode: '+962'),
  Country(name: 'Kenya', isoCode: 'KE', dialCode: '+254'),
  Country(name: 'Kuwait', isoCode: 'KW', dialCode: '+965'),
  Country(name: 'Lebanon', isoCode: 'LB', dialCode: '+961'),
  Country(name: 'Libya', isoCode: 'LY', dialCode: '+218'),
  Country(name: 'Malaysia', isoCode: 'MY', dialCode: '+60'),
  Country(name: 'Mexico', isoCode: 'MX', dialCode: '+52'),
  Country(name: 'Morocco', isoCode: 'MA', dialCode: '+212'),
  Country(name: 'Netherlands', isoCode: 'NL', dialCode: '+31'),
  Country(name: 'New Zealand', isoCode: 'NZ', dialCode: '+64'),
  Country(name: 'Nigeria', isoCode: 'NG', dialCode: '+234'),
  Country(name: 'Norway', isoCode: 'NO', dialCode: '+47'),
  Country(name: 'Oman', isoCode: 'OM', dialCode: '+968'),
  Country(name: 'Pakistan', isoCode: 'PK', dialCode: '+92'),
  Country(name: 'Palestine', isoCode: 'PS', dialCode: '+970'),
  Country(name: 'Philippines', isoCode: 'PH', dialCode: '+63'),
  Country(name: 'Poland', isoCode: 'PL', dialCode: '+48'),
  Country(name: 'Portugal', isoCode: 'PT', dialCode: '+351'),
  Country(name: 'Qatar', isoCode: 'QA', dialCode: '+974'),
  Country(name: 'Romania', isoCode: 'RO', dialCode: '+40'),
  Country(name: 'Russia', isoCode: 'RU', dialCode: '+7'),
  Country(name: 'Saudi Arabia', isoCode: 'SA', dialCode: '+966'),
  Country(name: 'Singapore', isoCode: 'SG', dialCode: '+65'),
  Country(name: 'South Africa', isoCode: 'ZA', dialCode: '+27'),
  Country(name: 'South Korea', isoCode: 'KR', dialCode: '+82'),
  Country(name: 'Spain', isoCode: 'ES', dialCode: '+34'),
  Country(name: 'Sudan', isoCode: 'SD', dialCode: '+249'),
  Country(name: 'Sweden', isoCode: 'SE', dialCode: '+46'),
  Country(name: 'Switzerland', isoCode: 'CH', dialCode: '+41'),
  Country(name: 'Syria', isoCode: 'SY', dialCode: '+963'),
  Country(name: 'Tunisia', isoCode: 'TN', dialCode: '+216'),
  Country(name: 'Turkey', isoCode: 'TR', dialCode: '+90'),
  Country(name: 'Ukraine', isoCode: 'UA', dialCode: '+380'),
  Country(name: 'United Arab Emirates', isoCode: 'AE', dialCode: '+971'),
  Country(name: 'United Kingdom', isoCode: 'GB', dialCode: '+44'),
  Country(name: 'United States', isoCode: 'US', dialCode: '+1'),
  Country(name: 'Yemen', isoCode: 'YE', dialCode: '+967'),
];
