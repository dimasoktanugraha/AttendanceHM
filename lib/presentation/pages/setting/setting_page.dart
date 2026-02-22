import 'package:attendancehm/presentation/pages/setting/provider/locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';
import '../../routes/app_router.dart';
import '../../widgets/location_item.dart';
import 'provider/location_provider.dart';
import 'provider/theme_provider.dart';

class SettingPage extends ConsumerStatefulWidget {
  const SettingPage({super.key});

  @override
  ConsumerState<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends ConsumerState<SettingPage> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final strings = AppLocalizations.of(context)!;

    final isDark = ref.watch(themeProvider);
    final locale = ref.watch(localeProvider);
    final locationState = ref.watch(locationProvider);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text(strings.titleSetting), centerTitle: true),
        body: ListView(
          scrollDirection: Axis.vertical,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.business,
                          color: colorScheme.primary,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          strings.officeLocation,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Spacer(),
                        SizedBox(
                          height: 40,
                          child: FilledButton.icon(
                            onPressed: () {
                              context.goNamed(
                                RouteConstants.map,
                                pathParameters: PathParameters(
                                  rootTab: RootTab.setting,
                                ).toMap(),
                              );
                            },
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
                            icon: const Icon(Icons.pin_drop),
                            label: Text(strings.change),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    locationState.when(
                      data: (location) => locationItem(
                        context,
                        location.latitude,
                        location.longitude,
                      ),
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (err, stack) => Text(
                        'Error: $err',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: Text(strings.darkMode),
              trailing: Switch(
                value: isDark,
                onChanged: (value) =>
                    ref.read(themeProvider.notifier).toggleTheme(),
              ),
            ),
            SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.translate),
              title: Text(strings.english),
              trailing: Switch(
                value: locale.languageCode == 'en',
                onChanged: (value) => ref
                    .read(localeProvider.notifier)
                    .setLocale(locale.languageCode == 'en' ? 'id' : 'en'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
