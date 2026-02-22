import 'package:attendancehm/presentation/routes/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final routerProvider = Provider((ref) {
  final appRouter = AppRouter();
  return appRouter.router;
});
