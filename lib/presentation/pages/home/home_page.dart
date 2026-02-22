import 'dart:async';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../data/models/attendance_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/address_item.dart';
import '../history/provider/history_provider.dart';
import '../setting/provider/location_provider.dart';
import 'provider/attendance_provider.dart';
import 'provider/user_address_provider.dart';
import 'provider/user_location_provider.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkGps();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      checkGps();
    }
  }

  Future<void> checkGps() async {
    ref.invalidate(userLocationStreamProvider);

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!mounted) return;

    if (!serviceEnabled) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        headerAnimationLoop: false,
        animType: AnimType.topSlide,
        title: 'GPS Disabled',
        desc: 'Please enable your location services (GPS) to use this app.',
        btnOkText: 'Open Settings',
        btnOkOnPress: () {
          Geolocator.openLocationSettings();
        },
      ).show();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (!mounted) return;

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (!mounted) return;

      if (permission == LocationPermission.denied) {
        _showPermissionDeniedDialog();
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showPermissionDeniedDialog(isPermanent: true);
      return;
    }

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      ref.invalidate(userLocationStreamProvider);
      await ref.read(userLocationStreamProvider.future);
    }
  }

  void _showPermissionDeniedDialog({bool isPermanent = false}) {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      title: 'Permission Required',
      desc: isPermanent
          ? 'Location permission is permanently denied. Please enable it in App Settings.'
          : 'Location permission is required for attendance tracking.',
      btnOkText: isPermanent ? 'Open App Settings' : 'Try Again',
      btnOkOnPress: () {
        if (isPermanent) {
          Geolocator.openAppSettings();
        } else {
          checkGps();
        }
      },
    ).show();
  }

  void _handleAttendance(WidgetRef ref, String type, Position pos) {
    final officeLocation = ref.read(locationProvider).value;

    if (officeLocation == null ||
        (officeLocation.latitude == 0.0 && officeLocation.longitude == 0.0)) {
      AwesomeDialog(
        context: ref.context,
        dialogType: DialogType.warning,
        headerAnimationLoop: false,
        animType: AnimType.topSlide,
        title: 'Warning',
        desc: 'Please Setup First Pinned Office Location in Setting Menu',
        btnOkOnPress: () {},
      ).show();
    } else {
      ref
          .read(attendanceProvider.notifier)
          .submitAttendance(type, pos.latitude, pos.longitude);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gpsAsync = ref.watch(userLocationStreamProvider);
    final addressAsync = ref.watch(addressProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final strings = AppLocalizations.of(context)!;

    ref.listen<AsyncValue<AttendanceModel?>>(attendanceProvider, (
      previous,
      next,
    ) {
      next.whenOrNull(
        data: (attendance) {
          if (attendance == null) return;

          if (attendance.status == 'Approved') {
            AwesomeDialog(
              context: context,
              animType: AnimType.leftSlide,
              headerAnimationLoop: false,
              dialogType: DialogType.success,
              title: strings.success,
              desc: strings.yourAttendanceHasBeenApproved,
              btnOkIcon: Icons.check_circle,
            ).show();
          } else {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.error,
              animType: AnimType.rightSlide,
              headerAnimationLoop: false,
              title: strings.rejected,
              desc: strings.yourAttendanceHasBeenDeclined,
              btnOkIcon: Icons.cancel,
              btnOkColor: Colors.red,
            ).show();
          }

          ref.read(historyProvider.notifier).getHistory();

          // Clear attendance state so dialog doesn't pop up again on rebuild
          ref.read(attendanceProvider.notifier).reset();
        },
        error: (message, _) {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.error,
            animType: AnimType.rightSlide,
            headerAnimationLoop: false,
            title: strings.error,
            btnOkIcon: Icons.cancel,
            btnOkColor: Colors.red,
          ).show();
          ref.read(attendanceProvider.notifier).reset();
        },
      );
    });

    return Scaffold(
      body: SafeArea(
        child: gpsAsync.when(
          data: (pos) {
            return ListView(
              children: [
                addressItem(
                  context,
                  pos.longitude,
                  pos.latitude,
                  addressAsync.value ?? strings.findingAddress,
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 40,
                          child: FilledButton.icon(
                            onPressed: () =>
                                _handleAttendance(ref, 'clock-in', pos),
                            style: FilledButton.styleFrom(
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.primary,
                              foregroundColor: Theme.of(
                                context,
                              ).colorScheme.onPrimary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            icon: const Icon(Icons.login_rounded),
                            label: Text(strings.navClockIn),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: SizedBox(
                          height: 40,
                          child: FilledButton.icon(
                            onPressed: () =>
                                _handleAttendance(ref, 'clock-out', pos),
                            style: FilledButton.styleFrom(
                              backgroundColor: colorScheme.primary,
                              foregroundColor: colorScheme.onPrimary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            icon: const Icon(Icons.logout_rounded),
                            label: Text(strings.navClockOut),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],
            );
          },
          error: (err, stack) {
            if (err.toString().contains('permission')) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(strings.permissionRequired),
                    ElevatedButton(
                      onPressed: () => checkGps(),
                      child: Text(strings.grantPermission),
                    ),
                  ],
                ),
              );
            }
            return Center(child: Text("Error: $err"));
          },
          loading: () => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 10),
                Text(strings.findingLocation),
                TextButton(
                  onPressed: () => ref.invalidate(userLocationStreamProvider),
                  child: Text(strings.retry),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
