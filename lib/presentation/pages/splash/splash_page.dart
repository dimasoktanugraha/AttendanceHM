import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../common/colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../routes/app_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    context.goNamed(
      RouteConstants.root,
      pathParameters: PathParameters().toMap(),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Text(
          AppLocalizations.of(context)?.titleSplash ?? '',
          style: TextStyle(
            color: AppColors.grey,
            fontWeight: FontWeight.w600,
            fontSize: 30,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
