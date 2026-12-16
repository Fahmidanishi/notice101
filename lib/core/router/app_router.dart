import 'package:go_router/go_router.dart';
import 'package:notice101/features/notices/presentation/notices_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) => GoRouter(
  routes: [GoRoute(path: '/', builder: (_, _) => const NoticesScreen())],
);
