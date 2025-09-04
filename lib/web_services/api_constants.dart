
import '../core/flavors/src/config.dart';

class ApiConstants {
  static final _sharedInstance = ApiConstants._internal();

  ApiConstants._internal();

  static ApiConstants getInstance() {
    return _sharedInstance;
  }

  // final _auth = AllSharedPreferences.getInstance();
  // static String devHttpBaseUrl =
  //     Flavor.I.getString('devHttpBaseUrl') ?? 'http://dev.swayam.jio.com';
  // static String devHttpBaseIPUrl =
  //     Flavor.I.getString('devHttpBaseIPUrl') ?? 'https://10.169.141.4';
  // static String devHttpsBaseUrl =
  //     Flavor.I.getString('devHttpsBaseUrl') ?? 'https://dev.swayam.jio.com';
  // static String swayamDomainBaseUrl=Flavor.I.getString('swayamDomainBaseUrl')??'https://dev.swayam.jio.com';
  //
  // /// For Login and authentication
  // String devHttpsLoginUrl = Flavor.I.getString('login_host_address_port') ??
  //     'https://dev.swayam.jio.com:3002/tess/api/login?redirect=https://dev.swayam.jio.com/dev/dashboard';

  static String devHttpBaseUrl =
      Flavor.I.getString('devHttpBaseUrl') ?? 'http://kubedev.swayam.jio.com';
  static String devHttpBaseIPUrl =
      Flavor.I.getString('devHttpBaseIPUrl') ?? 'https://10.169.141.4';
  static String devHttpsBaseUrl =
      Flavor.I.getString('devHttpsBaseUrl') ?? 'https://kubedev.swayam.jio.com';

  /// For Login and authentication
  static String devHttpsLoginUrl = Flavor.I
          .getString('login_host_address_port') ??
      'https://dev.swayam.jio.com:3002/tess/api/login?redirect=https://dev.swayam.jio.com/dev/dashboard';
  static String swayamDomainBaseUrl =
      Flavor.I.getString('swayamDomainBaseUrl') ?? 'https://dev.swayam.jio.com';

  static const String downloadModule = "storage";
  static const String version = 'api/v1';
  static const String download = 'download';
  static const String module = "pef-admin";
  static const String sahyogModule = "employee-relation";
  static const String admin = "admin";
  static const String cohort = "cohort";
  static const String fetch = "fetch";
  static const String kpi = "kpi";
  static const String kpiMap = "kpi-map";
  static const String fileHistory = "file-history";
  static const String homeScreen = "home-screen";
  static const String homeCount = "tab-counts";
  static const String upload = "upload";
  static const String employee = "employee";
  static const String periodic = "periodic";
  static const String pefScore = "pef-score";
  static const String business = "business";
  static const String search = "search";
  static const String jobRole = "jobrole";
  static const String create = "create";
  static const String update = "update";
  static const String master = 'master';
  static const String allFields = 'all-fields';
  static const String allForms = 'all-forms';
  static const String allComponents = 'all-components';
  static const String dropDownMaster = 'get-masters';
  static const String forms = 'form';
  static const String createField = 'field';
  static const String createForms = 'create-form';
  static const String createComponent = 'component';
  static const String newIncident = 'view/render';
  static const String empDetails = 'emp-details';
  static const String empImage = 'multi-view';
  static const String imageModule = 'eprofile';
  static const String dashboardCount = 'dashboard/incident-counts';
  static const String incidentList = "dashboard/incident-list";
  static const String createIncident = 'incident';
  static const String incidentType = 'master/enquiry-type';
  static const String home = 'home-page?';
  static const String uploadAttachment = 'attachments';
  static const String downloadAttachment = 'get-attachment';
  static const String workFlow = 'workflow';

  /// APIs ports
  static const int port_3000 = 3000;
  static const int port_3001 = 3001;
  static const int port_3002 = 3002;
  static const int port_3003 = 3003;
  static const int port_3004 = 3004;
  static const int port_3005 = 3005;

  ///API for fetch
  static final baseUrl = '$devHttpsBaseUrl/$module/$version';
  static final baseUrlForFetch = "$devHttpsBaseUrl/$module/$version/$admin";

  /// APIs Endpoints

  static String getUploadFile() {
    String api = "$baseUrlForFetch/$upload/$employee/$periodic/$pefScore";
    return api;
  }

  static String getBusiness() {
    String api = "$baseUrlForFetch/$business/$fetch";
    return api;
  }

  static String getFileHistory() {
    String api = "$baseUrlForFetch/$homeScreen/$fileHistory";
    return api;
  }

  static String getHomeCount() {
    String api = "$baseUrlForFetch/$homeScreen/$homeCount";
    return api;
  }

  static String getCohort() {
    String api = "$baseUrlForFetch/$cohort/$fetch";
    return api;
  }

  static String getKpi() {
    String api = "$devHttpsBaseUrl/$module/$version/$admin/$kpiMap/$fetch";
    return api;
  }

  static String getDownloadApi() {
    String api = "$swayamDomainBaseUrl/$downloadModule/$version/$download";
    return api;
  }

  static String getJobRole() {
    String api = "$baseUrlForFetch/$search/$jobRole";
    return api;
  }

  static String getEmployee() {
    String api = '$baseUrlForFetch/$search/$employee';

    return api;
  }

  static String saveCohortData() {
    String api = "$baseUrlForFetch/$cohort/$create";
    return api;
  }

  static String getKpiFetchMasters() {
    String api = '$baseUrlForFetch/$kpi/$fetch';
    return api;
  }

  static String getMapKpi() {
    String api = '$baseUrlForFetch/$kpiMap/$fetch';
    return api;
  }

  static String createKpi() {
    String api = '$baseUrlForFetch/$kpi/$create';
    return api;
  }

  static String saveKpi() {
    String api = '$baseUrlForFetch/$kpiMap/$create';
    return api;
  }

  static String updateCohort() {
    String api = '$baseUrlForFetch/$cohort/$update';
    return api;
  }

  static String getAllFields() {
    String api = '$devHttpsBaseUrl/$sahyogModule/$version/$master/$allFields';
    return api;
  }

  static String getAllForms() {
    String api = '$devHttpsBaseUrl/$sahyogModule/$version/$master/$allForms';
    return api;
  }

  static String getAllComponents() {
    String api = '$devHttpsBaseUrl/$sahyogModule/$version/$master/$allComponents';
    return api;
  }

  static String getDropDownMaster() {
    String api = '$devHttpsBaseUrl/$sahyogModule/$version/$master/$dropDownMaster';
    return api;
  }
  static final  dashboardCountUrl = '$devHttpsBaseUrl/$sahyogModule/$version/$dashboardCount';
  static final  homePageUrl = '$devHttpsBaseUrl/$sahyogModule/$version/$home';
  static final  empImageUrl = '$devHttpsBaseUrl/$imageModule/$version/$empImage';
  static final incidentListUrl = '$devHttpsBaseUrl/$sahyogModule/$version/$incidentList';
  static final newIncidentUrl =
      '$devHttpsBaseUrl/$sahyogModule/$version/$newIncident';
  static final empDetailsUrl = '$devHttpsBaseUrl/$sahyogModule/$version/$empDetails';
  static final createIncidentUrl =
      '$devHttpsBaseUrl/$sahyogModule/$version/$createIncident';
  static final incidentTypeUrl = '$devHttpsBaseUrl/$sahyogModule/$version';
  static final uploadAttachmentUrl='$devHttpsBaseUrl/$sahyogModule/$version/$uploadAttachment';
  static final downloadAttachmentUrl='$devHttpsBaseUrl/$sahyogModule/$version/$downloadAttachment';
  // static final getAllFieldsUrl =
  //     '$devHttpsBaseUrl/$sahyogModule/$version/$master/$allFields';
  // static final getAllFormsUrl =
  //     '$devHttpsBaseUrl/$sahyogModule/$version/$master/$allForms';
  // static final getAllComponentsUrl =
  //     '$devHttpsBaseUrl/$sahyogModule/$version/$master/$allComponents';
  static final createFormUrl =
      '$devHttpsBaseUrl/$sahyogModule/$version/$master/$forms';

  static final createAllFormUrl =
      '$devHttpsBaseUrl/$sahyogModule/$version/$master/$createForms';
  static final createComponentUrl =
      "$devHttpsBaseUrl/$sahyogModule/$version/$master/$createComponent";
  static final createFieldUrl =
      "$devHttpsBaseUrl/$sahyogModule/$version/$master/$createField";
  static final createWorkFlowUrl =
      "$devHttpsBaseUrl/$sahyogModule/$version/$master/$workFlow";
  // static final dropDownMasterUrl ="$baseUrlForFetch/$master/$dropDownMaster";

  /// APIs Urls
}
