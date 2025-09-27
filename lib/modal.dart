enum WeatherState { idle, loading, loaded, error, notFound }

class WeatherModel {
  String cityName;
  double temp;
  int weatherCode;
  double windSpeed;
  int humidity;
  int uvIndex;

  WeatherModel({required this.cityName, required this.temp, required this.weatherCode, required this.windSpeed, required this.humidity, required this.uvIndex});

  factory WeatherModel.fromJson(Map<String, dynamic> data, String city) {
    dynamic currentWeather = data['current_weather'];
    dynamic hourly = data['hourly'];
    dynamic currentTime = currentWeather['time'];
    List<String> times = List<String>.from(hourly['time']);
    int index = times.indexOf(currentTime);
    int findClosestHourIndex(List<String> times, String currentTime) {
      DateTime current = DateTime.parse(currentTime);
      int closestIndex = 0;
      Duration smallestDiff = Duration(hours: 999);

      for (int i = 0; i < times.length; i++) {
        DateTime time = DateTime.parse(times[i]);
        Duration diff = (time.difference(current)).abs();
        if (diff < smallestDiff) {
          smallestDiff = diff;
          closestIndex = i;
        }
      }
      return closestIndex;
    }

    int humidity = index != -1 ? findClosestHourIndex(times, currentTime) : 0;
    int uvIndex = index != -1 ? findClosestHourIndex(times, currentTime) : 0;
    return WeatherModel(
      cityName: city,
      temp: double.tryParse(currentWeather['temperature'].toString()) ?? 0,
      weatherCode: int.tryParse(currentWeather['weathercode'].toString()) ?? 0,
      windSpeed: double.tryParse(currentWeather['windspeed'].toString()) ?? 0,
      humidity: humidity,
      uvIndex: uvIndex,
    );
  }
}

enum City {
  // ---------- Andhra Pradesh Districts ----------
  alluriSitharamaRaju(17.6, 81.9, "Alluri Sitharama Raju"),
  anakapalli(17.7, 83.0, "Anakapalli"),
  anantapuram(14.7, 77.6, "Anantapuram"),
  annamayya(13.9, 78.4, "Annamayya"),
  bapatla(15.9, 80.5, "Bapatla"),
  chittoor(13.2, 79.1, "Chittoor"),
  eastGodavari(17.0, 82.3, "East Godavari"),
  eluru(16.7, 81.1, "Eluru"),
  guntur(16.3, 80.4, "Guntur"),
  kakinada(17.0, 82.3, "Kakinada"),
  konaseema(16.6, 82.0, "Konaseema"),
  krishna(16.6, 81.0, "Krishna"),
  kurnool(15.8, 78.0, "Kurnool"),
  nandyal(15.5, 78.5, "Nandyal"),
  ntr(16.5, 80.6, "NTR"),
  palnadu(16.6, 79.9, "Palnadu"),
  parvathipuramManyam(18.8, 83.4, "Parvathipuram Manyam"),
  prakasam(15.7, 79.9, "Prakasam"),
  sriPottiSriramuluNellore(14.4, 79.9, "Sri Potti Sriramulu Nellore"),
  sriSathyaSai(14.2, 77.8, "Sri Sathya Sai"),
  srikakulam(18.3, 83.9, "Srikakulam"),
  tirupati(13.6, 79.4, "Tirupati"),
  vijayawada(16.5062, 80.6480, "Vijayawada"),
  visakhapatnam(17.7, 83.3, "Visakhapatnam"),
  vizianagaram(18.1, 83.4, "Vizianagaram"),
  westGodavari(16.8, 81.5, "West Godavari"),
  ysrKadapa(14.5, 78.8, "YSR Kadapa"),

  // ---------- Indian States & UT Capitals ----------
  andhraPradesh(16.5062, 80.6480, "Andhra Pradesh (Amaravati/Vijayawada)"),
  arunachalPradesh(27.1020, 93.6920, "Arunachal Pradesh (Itanagar)"),
  assam(26.1445, 91.7362, "Assam (Dispur/Guwahati)"),
  bihar(25.5941, 85.1376, "Bihar (Patna)"),
  chhattisgarh(21.2514, 81.6296, "Chhattisgarh (Raipur)"),
  goa(15.4909, 73.8278, "Goa (Panaji)"),
  gujarat(23.0225, 72.5714, "Gujarat (Gandhinagar/Ahmedabad)"),
  haryana(28.4595, 77.0266, "Haryana (Chandigarh)"),
  himachalPradesh(31.1048, 77.1734, "Himachal Pradesh (Shimla)"),
  jharkhand(23.3441, 85.3096, "Jharkhand (Ranchi)"),
  karnataka(12.9716, 77.5946, "Karnataka (Bengaluru)"),
  kerala(8.5241, 76.9366, "Kerala (Thiruvananthapuram)"),
  madhyaPradesh(23.2599, 77.4126, "Madhya Pradesh (Bhopal)"),
  maharashtra(18.5204, 73.8567, "Maharashtra (Mumbai)"),
  manipur(24.8170, 93.9368, "Manipur (Imphal)"),
  meghalaya(25.5788, 91.8933, "Meghalaya (Shillong)"),
  mizoram(23.1645, 92.9376, "Mizoram (Aizawl)"),
  nagaland(25.6751, 94.1086, "Nagaland (Kohima)"),
  odisha(20.2961, 85.8245, "Odisha (Bhubaneswar)"),
  punjab(30.7333, 76.7794, "Punjab (Chandigarh)"),
  rajasthan(26.9124, 75.7873, "Rajasthan (Jaipur)"),
  sikkim(27.5330, 88.5122, "Sikkim (Gangtok)"),
  tamilNadu(13.0827, 80.2707, "Tamil Nadu (Chennai)"),
  telangana(17.3850, 78.4867, "Telangana (Hyderabad)"),
  tripura(23.8315, 91.2868, "Tripura (Agartala)"),
  uttarPradesh(26.8467, 80.9462, "Uttar Pradesh (Lucknow)"),
  uttarakhand(30.3165, 78.0322, "Uttarakhand (Dehradun)"),
  westBengal(22.5726, 88.3639, "West Bengal (Kolkata)"),

  delhi(28.7041, 77.1025, "Delhi"),
  chandigarh(30.7333, 76.7794, "Chandigarh"),
  jammuKashmir(34.0837, 74.7973, "Jammu & Kashmir (Srinagar/Jammu)"),
  ladakh(34.1526, 77.5770, "Ladakh (Leh)"),
  puducherry(11.9416, 79.8083, "Puducherry"),
  andamanNicobar(11.7401, 92.6586, "Andaman & Nicobar (Port Blair)"),
  lakshadweep(10.5667, 72.6417, "Lakshadweep (Kavaratti)"),

  // ---------- Major US Cities ----------
  newYork(40.7128, -74.0060, "New York"),
  losAngeles(34.0522, -118.2437, "Los Angeles"),
  chicago(41.8781, -87.6298, "Chicago"),
  houston(29.7604, -95.3698, "Houston"),
  phoenix(33.4484, -112.0740, "Phoenix"),
  philadelphia(39.9526, -75.1652, "Philadelphia"),
  sanAntonio(29.4241, -98.4936, "San Antonio"),
  sanDiego(32.7157, -117.1611, "San Diego"),
  dallas(32.7767, -96.7970, "Dallas"),
  sanJose(37.3382, -121.8863, "San Jose"),
  miami(25.7617, -80.1918, "Miami"),
  seattle(47.6062, -122.3321, "Seattle"),
  boston(42.3601, -71.0589, "Boston"),
  washingtonDC(38.9072, -77.0369, "Washington, D.C."),
  atlanta(33.7490, -84.3880, "Atlanta"),
  detroit(42.3314, -83.0458, "Detroit"),
  denver(39.7392, -104.9903, "Denver"),
  lasVegas(36.1699, -115.1398, "Las Vegas"),
  orlando(28.5383, -81.3792, "Orlando"),
  sanFrancisco(37.7749, -122.4194, "San Francisco");

  final double lat;
  final double lon;
  final String fullName;

  const City(this.lat, this.lon, this.fullName);
}
