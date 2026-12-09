import 'package:brick_clean/app/burst_route.dart';
import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/burst/presentation/burst_picker_screen.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_screen.dart';
import 'package:brick_clean/features/insights/presentation/stats_screen.dart';
import 'package:brick_clean/features/library_access/presentation/library_screen.dart';
import 'package:brick_clean/features/review/presentation/album_screen.dart';
import 'package:brick_clean/features/review/presentation/review_screen.dart';
import 'package:brick_clean/features/review/presentation/tray_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

abstract final class AppRoutes {
  static const home = '/';
  static const review = '/review/:queue/:filter';
  static const tray = '/tray/:session';
  static const suggestions = '/suggestions';
  static const stats = '/stats';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) => GoRouter(
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const LibraryScreen(),
    ),
    GoRoute(
      path: AppRoutes.review,
      redirect: (context, state) =>
          ReviewRoute.decode(
                state.pathParameters['queue'],
                state.pathParameters['filter'],
              ) ==
              null
          ? AppRoutes.home
          : null,
      builder: (context, state) => ReviewScreen(
        target: ReviewRoute.decode(
          state.pathParameters['queue'],
          state.pathParameters['filter'],
        )!,
      ),
    ),
    GoRoute(
      path: AlbumRoutes.path,
      builder: (context, state) => AlbumScreen(
        filter: AlbumRoutes.filterOf(state.pathParameters['filter']),
      ),
    ),
    GoRoute(
      path: AppRoutes.suggestions,
      builder: (context, state) => const EasyWinsScreen(),
    ),
    GoRoute(
      path: AppRoutes.stats,
      builder: (context, state) => const StatsScreen(),
    ),
    GoRoute(
      path: BurstRoutes.path,
      redirect: (context, state) =>
          BurstRoutes.decode(state.pathParameters) == null
          ? AppRoutes.home
          : null,
      builder: (context, state) =>
          BurstPickerScreen(target: BurstRoutes.decode(state.pathParameters)!),
    ),
    GoRoute(
      path: AppRoutes.tray,
      builder: (context, state) =>
          TrayScreen(sessionId: state.pathParameters['session']!),
    ),
  ],
);
