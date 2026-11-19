import 'package:vorapicks/features/dashboard/models/rider_job.dart';
import 'package:vorapicks/features/dashboard/models/rider_job_tab.dart';

class RiderDashboardState {
  const RiderDashboardState({
    this.riderName = 'Emeka Johnson',
    this.rating = 4.9,
    this.totalTrips = 312,
    this.deliveriesCount = 7,
    this.earnings = r'$24.5',
    this.distanceKm = '48.2 km',
    this.selectedTab = RiderJobTab.availableJobs,
    this.availableJobs = const [],
    this.myDeliveries = const [],
    this.isLoading = false,
    this.error,
  });

  final String riderName;
  final double rating;
  final int totalTrips;
  final int deliveriesCount;
  final String earnings;
  final String distanceKm;
  final RiderJobTab selectedTab;
  final List<RiderJob> availableJobs;
  final List<RiderJob> myDeliveries;
  final bool isLoading;
  final String? error;

  RiderDashboardState copyWith({
    String? riderName,
    double? rating,
    int? totalTrips,
    int? deliveriesCount,
    String? earnings,
    String? distanceKm,
    RiderJobTab? selectedTab,
    List<RiderJob>? availableJobs,
    List<RiderJob>? myDeliveries,
    bool? isLoading,
    Object? error = _errorSentinel,
  }) {
    return RiderDashboardState(
      riderName: riderName ?? this.riderName,
      rating: rating ?? this.rating,
      totalTrips: totalTrips ?? this.totalTrips,
      deliveriesCount: deliveriesCount ?? this.deliveriesCount,
      earnings: earnings ?? this.earnings,
      distanceKm: distanceKm ?? this.distanceKm,
      selectedTab: selectedTab ?? this.selectedTab,
      availableJobs: availableJobs ?? this.availableJobs,
      myDeliveries: myDeliveries ?? this.myDeliveries,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _errorSentinel = Object();
