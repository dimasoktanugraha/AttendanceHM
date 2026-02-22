import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

Widget locationItem(BuildContext context, double lat, double long) {
  final strings = AppLocalizations.of(context)!;
  final colorScheme = Theme.of(context).colorScheme;

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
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
              : Text(lat.toString(), style: TextStyle(fontSize: 12)),
        ],
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
              : Text(long.toString(), style: const TextStyle(fontSize: 12)),
        ],
      ),
      Container(),
    ],
  );
}
