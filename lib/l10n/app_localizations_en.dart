// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get titleSplash => 'HM Attendance Apps';

  @override
  String get navHome => 'HOME';

  @override
  String get navHistory => 'HISTORY';

  @override
  String get navSetting => 'SETTING';

  @override
  String get titleHistory => 'Attendance History';

  @override
  String get noHistory => 'No Attendance History';

  @override
  String get approved => 'Approved';

  @override
  String get rejected => 'Rejected';

  @override
  String get retry => 'Retry';

  @override
  String get locationPermissionDenied => 'Location permissions are Denied';

  @override
  String get locationPermissionPermanentlyRejected =>
      'Location permissions are Permanently Denied';

  @override
  String get gpsServiceDisabled =>
      'GPS Service is not enabled, turn on GPS location';

  @override
  String get warning => 'Warning';

  @override
  String get pleaseSetupOfficeLocation =>
      'Please Setup First Pinned Office Location in Setting Menu';

  @override
  String get success => 'Success';

  @override
  String get yourAttendanceHasBeenApproved =>
      'Your Attendance has been Approved';

  @override
  String get yourAttendanceHasBeenDeclined =>
      'Your Attendance has been Rejected';

  @override
  String get locationFarFromOffice => 'Your location is far from office (>50m)';

  @override
  String get error => 'Error';

  @override
  String get findingAddress => 'Finding Address...';

  @override
  String get navClockIn => 'Clock-In';

  @override
  String get navClockOut => 'Clock-Out';

  @override
  String get map => 'Map';

  @override
  String get saveOfficeLocation => 'Save Office Location';

  @override
  String get titleSetting => 'Setting';

  @override
  String get officeLocation => 'Office Location';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get save => 'Save';

  @override
  String get change => 'Change';

  @override
  String get cancel => 'Cancel';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get myLocation => 'My Location';

  @override
  String get myAddress => 'Address :';

  @override
  String get permissionRequired => 'Location Permission Required';

  @override
  String get grantPermission => 'Grant Permission';

  @override
  String get findingLocation => 'Finding Location...';

  @override
  String get english => 'English';
}
