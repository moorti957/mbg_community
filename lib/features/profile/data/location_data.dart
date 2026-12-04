/// Lightweight location data
/// Add more countries as needed
class LocationData {
  LocationData._();

  static Map<String, List<String>> countryStates = {
    'India': [
      'Andhra Pradesh',
      'Assam',
      'Bihar',
      'Delhi',
      'Goa',
      'Gujarat',
      'Haryana',
      'Himachal Pradesh',
      'Karnataka',
      'Kerala',
      'Madhya Pradesh',
      'Maharashtra',
      'Odisha',
      'Punjab',
      'Rajasthan',
      'Tamil Nadu',
      'Telangana',
      'Uttar Pradesh',
      'Uttarakhand',
      'West Bengal',
    ],
    'United States': [
      'California',
      'Florida',
      'Illinois',
      'New York',
      'Pennsylvania',
      'Texas',
      'Washington',
    ],
    'United Kingdom': ['England', 'Scotland', 'Wales', 'Northern Ireland'],
    'Canada': ['Alberta', 'British Columbia', 'Ontario', 'Quebec'],
    'Australia': [
      'New South Wales',
      'Queensland',
      'South Australia',
      'Victoria',
      'Western Australia',
    ],
  };

  static Map<String, List<String>> stateCities = {
    // India
    'Rajasthan': ['Jaipur', 'Jodhpur', 'Udaipur', 'Kota', 'Ajmer'],
    'Maharashtra': ['Mumbai', 'Pune', 'Nagpur', 'Nashik', 'Aurangabad'],
    'Karnataka': ['Bengaluru', 'Mysuru', 'Mangaluru', 'Hubballi'],
    'Delhi': ['New Delhi', 'Dwarka', 'Rohini', 'Saket'],
    'Gujarat': ['Ahmedabad', 'Surat', 'Vadodara', 'Rajkot'],
    'Tamil Nadu': ['Chennai', 'Coimbatore', 'Madurai', 'Salem'],
    'Uttar Pradesh': ['Lucknow', 'Kanpur', 'Varanasi', 'Agra', 'Noida'],
    'West Bengal': ['Kolkata', 'Howrah', 'Durgapur', 'Siliguri'],
    'Kerala': ['Thiruvananthapuram', 'Kochi', 'Kozhikode'],
    'Punjab': ['Amritsar', 'Ludhiana', 'Jalandhar'],
    // US
    'California': ['Los Angeles', 'San Francisco', 'San Diego', 'San Jose'],
    'New York': ['New York City', 'Buffalo', 'Rochester', 'Albany'],
    'Texas': ['Houston', 'Dallas', 'Austin', 'San Antonio'],
    'Florida': ['Miami', 'Orlando', 'Tampa', 'Jacksonville'],
    // UK
    'England': ['London', 'Manchester', 'Birmingham', 'Liverpool'],
    'Scotland': ['Edinburgh', 'Glasgow', 'Aberdeen'],
    // Canada
    'Ontario': ['Toronto', 'Ottawa', 'Hamilton', 'London'],
    'British Columbia': ['Vancouver', 'Victoria', 'Surrey'],
    // Australia
    'New South Wales': ['Sydney', 'Newcastle', 'Wollongong'],
    'Victoria': ['Melbourne', 'Geelong', 'Ballarat'],
  };

  /// Returns list of countries
  static List<String> get countries => countryStates.keys.toList();

  /// Returns states for a given country
  static List<String> statesFor(String? country) {
    if (country == null || country.isEmpty) return [];
    return countryStates[country] ?? [];
  }

  /// Returns cities for a given state
  static List<String> citiesFor(String? state) {
    if (state == null || state.isEmpty) return [];
    return stateCities[state] ?? [];
  }
}
