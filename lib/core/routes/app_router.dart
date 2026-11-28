import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/profile_page.dart';
import '../../features/business_hub/presentation/cubit/business_hub_cubit.dart';
import '../../features/business_hub/presentation/pages/business_hub_page.dart';
import '../../features/car_catalog/presentation/cubit/car_catalog_cubit.dart';
import '../../features/car_catalog/presentation/pages/car_3d_viewer_page.dart';
import '../../features/car_catalog/presentation/pages/car_catalog_page.dart';
import '../../features/showroom/presentation/pages/car_details_page.dart';
import '../../features/chat/presentation/cubit/chat_cubit.dart';
import '../../features/chat/presentation/pages/chat_list_page.dart';
import '../../features/chat/presentation/pages/chat_room_page.dart';
import '../../features/home/presentation/pages/home_dashboard_page.dart';
import '../../features/map_services/presentation/cubit/map_services_cubit.dart';
import '../../features/map_services/presentation/pages/map_services_page.dart';
import '../../features/marketplaces/presentation/cubit/marketplaces_cubit.dart';
import '../../features/marketplaces/presentation/pages/marketplaces_page.dart';
import '../../features/my_garage/presentation/cubit/my_garage_cubit.dart';
import '../../features/my_garage/presentation/pages/ai_doctor_page.dart';
import '../../features/showroom/presentation/cubit/showroom_cubit.dart';
import '../../features/showroom/presentation/pages/showroom_page.dart';
import '../../features/tow_truck/presentation/cubit/tow_truck_cubit.dart';
import '../../features/tow_truck/presentation/pages/requests_bookings_page.dart';
import '../../features/tow_truck/presentation/pages/tow_sos_page.dart';
import '../constants/app_strings.dart';
import '../di/service_locator.dart';
import '../widgets/error_view.dart';
import '../widgets/main_nav_bar.dart';
import 'route_names.dart';

/// Application GoRouter featuring a [ShellRoute] for the 5 persistent tabs.
abstract final class AppRouter {
  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'rootNavigator');
  static final GlobalKey<NavigatorState> shellNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'shellNavigator');

  static GoRouter createRouter() {
    return GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: RouteNames.home,
      errorBuilder: (context, state) => Scaffold(
        body: ErrorView(
          message: state.error?.toString() ?? AppStrings.errorGeneric.tr(),
          onRetry: () => context.go(RouteNames.home),
        ),
      ),
      routes: [
        ShellRoute(
          navigatorKey: shellNavigatorKey,
          builder: (context, state, child) => _MainShellScaffold(
            currentPath: state.uri.path,
            child: child,
          ),
          routes: [
            GoRoute(
              path: RouteNames.home,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: HomeDashboardPage(),
              ),
            ),
            GoRoute(
              path: RouteNames.map,
              pageBuilder: (context, state) => NoTransitionPage(
                child: BlocProvider(
                  create: (_) => sl<MapServicesCubit>(),
                  child: const MapServicesPage(),
                ),
              ),
            ),
            GoRoute(
              path: RouteNames.showroom,
              pageBuilder: (context, state) => NoTransitionPage(
                child: BlocProvider(
                  create: (_) => sl<ShowroomCubit>()..loadShowroom(),
                  child: const ShowroomPage(),
                ),
              ),
            ),
            GoRoute(
              path: RouteNames.garage,
              pageBuilder: (context, state) => NoTransitionPage(
                child: BlocProvider(
                  create: (_) => sl<ShowroomCubit>()..loadShowroom(),
                  child: const ShowroomPage(),
                ),
              ),
            ),
            GoRoute(
              path: RouteNames.requests,
              pageBuilder: (context, state) => NoTransitionPage(
                child: BlocProvider(
                  create: (_) => sl<TowTruckCubit>(),
                  child: const RequestsBookingsPage(),
                ),
              ),
            ),
            GoRoute(
              path: RouteNames.profile,
              pageBuilder: (context, state) => NoTransitionPage(
                child: BlocProvider(
                  create: (_) => sl<AuthCubit>(),
                  child: const ProfilePage(),
                ),
              ),
            ),
          ],
        ),

        // Full-Screen Feature Routes (outside persistent bottom bar)
        GoRoute(
          path: RouteNames.login,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<AuthCubit>(),
            child: const LoginPage(),
          ),
        ),
        GoRoute(
          path: RouteNames.carCatalog,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<CarCatalogCubit>(),
            child: const CarCatalogPage(),
          ),
        ),
        GoRoute(
          path: RouteNames.carDetails,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) {
            final carId = state.pathParameters['carId'] ?? '';
            return CarDetailsPage(carId: carId);
          },
        ),
        GoRoute(
          path: RouteNames.carViewer3d,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) {
            final carId = state.pathParameters['carId'] ?? '';
            final modelUrl = state.extra as String?;
            return Car3dViewerPage(carId: carId, modelUrl: modelUrl);
          },
        ),
        GoRoute(
          path: RouteNames.marketplaces,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<MarketplacesCubit>(),
            child: const MarketplacesPage(),
          ),
        ),
        GoRoute(
          path: RouteNames.towTruckSos,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<TowTruckCubit>(),
            child: const TowSosPage(),
          ),
        ),
        GoRoute(
          path: RouteNames.businessHub,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<BusinessHubCubit>(),
            child: const BusinessHubPage(),
          ),
        ),
        GoRoute(
          path: RouteNames.chatList,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<ChatCubit>(),
            child: const ChatListPage(),
          ),
        ),
        GoRoute(
          path: RouteNames.chatRoom,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) {
            final roomId = state.pathParameters['roomId'] ?? '';
            return BlocProvider(
              create: (_) => sl<ChatCubit>(),
              child: ChatRoomPage(roomId: roomId),
            );
          },
        ),
        GoRoute(
          path: RouteNames.aiDoctor,
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<MyGarageCubit>(),
            child: const AiDoctorPage(),
          ),
        ),
      ],
    );
  }
}

class _MainShellScaffold extends StatelessWidget {
  final String currentPath;
  final Widget child;

  const _MainShellScaffold({
    required this.currentPath,
    required this.child,
  });

  static const List<String> _tabRoutes = [
    RouteNames.home,
    RouteNames.showroom,
    RouteNames.map,
    RouteNames.requests,
    RouteNames.profile,
  ];

  int _resolveIndex() {
    if (currentPath.startsWith(RouteNames.showroom) ||
        currentPath.startsWith(RouteNames.garage)) {
      return 1;
    }
    final idx = _tabRoutes.indexWhere((route) => currentPath.startsWith(route));
    return idx >= 0 ? idx : 0;
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _resolveIndex();
    final isHome = currentPath == RouteNames.home;

    return Scaffold(
      body: child,
      bottomNavigationBar: isHome
          ? null
          : MainNavBar(
              selectedIndex: selectedIndex,
              onTabSelected: (index) {
                final target = _tabRoutes[index];
                if (currentPath != target) {
                  context.go(target);
                }
              },
            ),
    );
  }
}

