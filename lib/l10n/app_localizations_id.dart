// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get titleSplash => 'HM Absensi Apps';

  @override
  String get navHome => 'BERANDA';

  @override
  String get navHistory => 'REKAP';

  @override
  String get navSetting => 'PENGATURAN';

  @override
  String get titleHistory => 'Rekap Absensi';

  @override
  String get noHistory => 'Tidak Ada Absensi';

  @override
  String get approved => 'Diterima';

  @override
  String get rejected => 'Ditolak';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get locationPermissionDenied => 'Izin lokasi ditolak';

  @override
  String get locationPermissionPermanentlyRejected =>
      'Izin lokasi ditolak secara permanen';

  @override
  String get gpsServiceDisabled =>
      'Layanan GPS tidak diaktifkan, aktifkan GPS lokasi';

  @override
  String get warning => 'Peringatan';

  @override
  String get pleaseSetupOfficeLocation =>
      'Mohon Atur Lokasi Kantor di Menu Pengaturan';

  @override
  String get success => 'Sukses';

  @override
  String get yourAttendanceHasBeenApproved => 'Absensi Anda telah disetujui';

  @override
  String get yourAttendanceHasBeenDeclined => 'Absensi Anda telah ditolak';

  @override
  String get locationFarFromOffice => 'Lokasi Anda jauh dari Kantor (>50m)';

  @override
  String get error => 'Bermasalah';

  @override
  String get findingAddress => 'Mencari Alamat...';

  @override
  String get navClockIn => 'Masuk';

  @override
  String get navClockOut => 'Keluar';

  @override
  String get map => 'Peta';

  @override
  String get saveOfficeLocation => 'Simpan Lokasi Kantor';

  @override
  String get titleSetting => 'Pengaturan';

  @override
  String get officeLocation => 'Lokasi Kantor';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get save => 'Simpan';

  @override
  String get change => 'Ubah';

  @override
  String get cancel => 'Batal';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get myLocation => 'Lokasi Saya';

  @override
  String get myAddress => 'Alamat :';

  @override
  String get permissionRequired => 'Izin Lokasi Dibutuhkan';

  @override
  String get grantPermission => 'Izinkan Lokasi';

  @override
  String get findingLocation => 'Mencari Lokasi...';

  @override
  String get english => 'Bahasa Inggris';
}
