import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

Widget addressItem(
  BuildContext context,
  double long,
  double lat,
  String address,
) {
  final strings = AppLocalizations.of(context)!;
  final colorScheme = Theme.of(context).colorScheme;

  return Padding(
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
              Icon(Icons.my_location, color: colorScheme.primary, size: 18),
              const SizedBox(width: 8),
              Text(
                strings.myLocation,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(strings.myAddress, style: TextStyle(fontSize: 14)),
                  Text(
                    (address.isEmpty) ? '-' : address,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    strings.latitude,
                    style: TextStyle(fontSize: 10, color: colorScheme.outline),
                  ),
                  (lat.toString().isEmpty)
                      ? const SizedBox(
                          height: 12,
                          width: 12,
                          child: CircularProgressIndicator(strokeWidth: 1),
                        )
                      : Text(
                          lat.toString(),
                          style: const TextStyle(fontSize: 12),
                        ),
                  const SizedBox(height: 2),
                  Text(
                    strings.longitude,
                    style: TextStyle(fontSize: 10, color: colorScheme.outline),
                  ),
                  (long.toString().isEmpty)
                      ? const SizedBox(
                          height: 12,
                          width: 12,
                          child: CircularProgressIndicator(strokeWidth: 1),
                        )
                      : Text(
                          long.toString(),
                          style: const TextStyle(fontSize: 12),
                        ),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
