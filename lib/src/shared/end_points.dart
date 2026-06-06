import '../../core/env.dart';

class ConstantsService {
  static String baseUrl = Env.apiBaseUrl;
  static String logInEndpoint = "/maintenances/login/";
  static String searchEndpoint =
      "/filters/contracts/contract-list-maintenance/";
  static String maintenanceEndpoint = "/maintenances/maintenance_mob/";
}
