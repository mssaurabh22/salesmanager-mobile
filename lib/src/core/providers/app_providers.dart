import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sales_manager_flutter/src/core/constants/api_constants.dart';
import 'package:sales_manager_flutter/src/core/models/session_models.dart';
import 'package:sales_manager_flutter/src/core/storage/session_storage.dart';
import 'package:sales_manager_flutter/src/features/activity/data/activity_models.dart';
import 'package:sales_manager_flutter/src/features/activity/data/activity_repository.dart';
import 'package:sales_manager_flutter/src/features/auth/data/auth_repository.dart';
import 'package:sales_manager_flutter/src/features/dashboard/data/dashboard_models.dart';
import 'package:sales_manager_flutter/src/features/dashboard/data/dashboard_repository.dart';
import 'package:sales_manager_flutter/src/features/followup/data/followup_models.dart';
import 'package:sales_manager_flutter/src/features/followup/data/followup_repository.dart';
import 'package:sales_manager_flutter/src/features/lead/data/lead_models.dart';
import 'package:sales_manager_flutter/src/features/lead/data/lead_repository.dart';
import 'package:sales_manager_flutter/src/features/report/data/report_models.dart';
import 'package:sales_manager_flutter/src/features/report/data/report_repository.dart';
import 'package:sales_manager_flutter/src/features/timeline/data/timeline_models.dart';
import 'package:sales_manager_flutter/src/features/timeline/data/timeline_repository.dart';

final sessionStorageProvider = Provider<SessionStorage>((Ref ref) => SessionStorage());

final authControllerProvider = AsyncNotifierProvider<AuthController, SessionUser?>(AuthController.new);

class AuthController extends AsyncNotifier<SessionUser?> {
  @override
  Future<SessionUser?> build() async {
    return ref.read(sessionStorageProvider).load();
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading<SessionUser?>();
    state = await AsyncValue.guard(() async {
      final SessionUser user = await ref.read(authRepositoryProvider).login(
            email: email,
            password: password,
          );
      await ref.read(sessionStorageProvider).save(user);
      return user;
    });
  }

  Future<void> logout() async {
    await ref.read(sessionStorageProvider).clear();
    state = const AsyncData<SessionUser?>(null);
  }

  Future<void> updateSession(SessionUser user) async {
    await ref.read(sessionStorageProvider).save(user);
    state = AsyncData<SessionUser?>(user);
  }
}

final dioProvider = Provider<Dio>((Ref ref) {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: <String, dynamic>{
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
        final SessionUser? session = ref.read(authControllerProvider).valueOrNull;
        if (session != null && session.accessToken.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer ${session.accessToken}';
        }
        handler.next(options);
      },
    ),
  );

  return dio;
});

final authRepositoryProvider = Provider<AuthRepository>((Ref ref) {
  return AuthRepository(ref.read(dioProvider));
});

final leadRepositoryProvider = Provider<LeadRepository>((Ref ref) {
  return LeadRepository(ref.read(dioProvider));
});

final activityRepositoryProvider = Provider<ActivityRepository>((Ref ref) {
  return ActivityRepository(ref.read(dioProvider));
});

final followUpRepositoryProvider = Provider<FollowUpRepository>((Ref ref) {
  return FollowUpRepository(ref.read(dioProvider));
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((Ref ref) {
  return DashboardRepository(ref.read(dioProvider));
});

final timelineRepositoryProvider = Provider<TimelineRepository>((Ref ref) {
  return TimelineRepository(ref.read(dioProvider));
});

final reportRepositoryProvider = Provider<ReportRepository>((Ref ref) {
  return ReportRepository(ref.read(dioProvider));
});

final employeeDashboardProvider = FutureProvider<EmployeeDashboard>((Ref ref) async {
  return ref.read(dashboardRepositoryProvider).fetchEmployeeDashboard();
});

final ownerDashboardProvider = FutureProvider<OwnerDashboard>((Ref ref) async {
  return ref.read(dashboardRepositoryProvider).fetchOwnerDashboard();
});

final todayFollowUpsProvider = FutureProvider<List<FollowUpResponse>>((Ref ref) async {
  return ref.read(followUpRepositoryProvider).fetchToday();
});

final missedFollowUpsProvider = FutureProvider<List<FollowUpResponse>>((Ref ref) async {
  return ref.read(followUpRepositoryProvider).fetchMissed();
});

final timelineProvider = FutureProvider.family<List<TimelineEvent>, int>((Ref ref, int leadId) async {
  return ref.read(timelineRepositoryProvider).fetchLeadTimeline(leadId);
});

final employeePerformanceReportProvider = FutureProvider<List<EmployeePerformanceReport>>((Ref ref) async {
  return ref.read(reportRepositoryProvider).fetchEmployeePerformance();
});

final leadsProvider = FutureProvider<List<LeadResponse>>((Ref ref) async {
  return ref.read(leadRepositoryProvider).fetchLeads();
});

final activitiesProvider = FutureProvider<List<ActivityResponse>>((Ref ref) async {
  return ref.read(activityRepositoryProvider).fetchMyActivities();
});
