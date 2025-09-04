import '../../core/flavors/src/config.dart';

class CustomStrings {

  String appVersion = Flavor.I.getString('app_version') ?? "0";
  static String incidentCategory = "Incident Category";
  static String swayamTitle = "Swayam";
  static String sahyogHome = "Sahyog Home";
  static String createNewIncident = "Create new Incident";
}
