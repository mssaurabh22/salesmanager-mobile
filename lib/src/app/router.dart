import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sales_manager_flutter/src/features/activity/presentation/activity_form_screen.dart';
import 'package:sales_manager_flutter/src/features/auth/presentation/login_screen.dart';
import 'package:sales_manager_flutter/src/features/dashboard/presentation/employee_dashboard_screen.dart';
import 'package:sales_manager_flutter/src/features/dashboard/presentation/owner_dashboard_screen.dart';
import 'package:sales_manager_flutter/src/features/followup/presentation/missed_followups_screen.dart';
import 'package:sales_manager_flutter/src/features/followup/presentation/today_followups_screen.dart';
import 'package:sales_manager_flutter/src/features/lead/presentation/lead_form_screen.dart';
import 'package:sales_manager_flutter/src/features/lead/presentation/reassign_leads_screen.dart';
import 'package:sales_manager_flutter/src/features/report/presentation/reports_screen.dart';
import 'package:sales_manager_flutter/src/features/timeline/presentation/timeline_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: <RouteBase>[
    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/employee',
      builder: (BuildContext context, GoRouterState state) => const EmployeeDashboardScreen(),
    ),
    GoRoute(
      path: '/owner',
      builder: (BuildContext context, GoRouterState state) => const OwnerDashboardScreen(),
    ),
    GoRoute(
      path: '/lead/new',
      builder: (BuildContext context, GoRouterState state) => const LeadFormScreen(),
    ),
    GoRoute(
      path: '/activity/new',
      builder: (BuildContext context, GoRouterState state) => const ActivityFormScreen(),
    ),
    GoRoute(
      path: '/followups/today',
      builder: (BuildContext context, GoRouterState state) => const TodayFollowUpsScreen(),
    ),
    GoRoute(
      path: '/followups/missed',
      builder: (BuildContext context, GoRouterState state) => const MissedFollowUpsScreen(),
    ),
    GoRoute(
      path: '/timeline/:leadId',
      builder: (BuildContext context, GoRouterState state) {
        final String rawLeadId = state.pathParameters['leadId'] ?? '1';
        final int leadId = int.tryParse(rawLeadId) ?? 1;
        return TimelineScreen(leadId: leadId);
      },
    ),
    GoRoute(
      path: '/reassign',
      builder: (BuildContext context, GoRouterState state) => const ReassignLeadsScreen(),
    ),
    GoRoute(
      path: '/reports',
      builder: (BuildContext context, GoRouterState state) => const ReportsScreen(),
    ),
  ],
);
