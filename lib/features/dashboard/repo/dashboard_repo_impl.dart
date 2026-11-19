import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/dashboard/models/rider_dashboard_state.dart';
import 'package:vorapicks/features/dashboard/models/rider_job.dart';
import 'package:vorapicks/features/dashboard/models/rider_job_tab.dart';
import 'package:vorapicks/features/dashboard/repo/dashboard_repo.dart';

@LazySingleton(as: DashboardRepository)
class DashboardRepositoryImpl
    with BaseRepository
    implements DashboardRepository {
  @override
  Future<ApiResponse<List<String>>> getCards() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 450));
      return const [
        'Protected feature module',
        'Shared session lifecycle',
        'AI-guided architecture',
      ];
    });
  }

  @override
  Future<ApiResponse<RiderDashboardState>> getRiderDashboardData() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      return const RiderDashboardState(
        riderName: 'Emeka Johnson',
        rating: 4.9,
        totalTrips: 312,
        deliveriesCount: 7,
        earnings: r'$24.5',
        distanceKm: '48.2 km',
        selectedTab: RiderJobTab.availableJobs,
        availableJobs: [
          RiderJob(
            id: 'ORD-0395',
            pickupName: 'Green Valley Farm',
            pickupAddress: '14 Farm Road, Epe, Lagos',
            dropoffName: 'Amaka Osei',
            dropoffAddress: '45 Admiralty Way, Lekki Phase 1',
            amount: '₦4,000.00',
            bonus: r'+$0.5 bonus',
          ),
          RiderJob(
            id: 'ORD-0392',
            pickupName: 'Sunshine Orchard',
            pickupAddress: '22 Orchard Drive, Badagry, Lagos',
            dropoffName: 'Fatima Aliyu',
            dropoffAddress: '3 Awolowo Road, Ikoyi, Lagos',
            amount: '₦6,000.00',
            bonus: r'+$0.5 bonus',
          ),
          RiderJob(
            id: 'ORD-0388',
            pickupName: 'FreshBite Bakery',
            pickupAddress: '12 Allen Avenue, Ikeja, Lagos',
            dropoffName: 'Chidi Nnamdi',
            dropoffAddress: '8 Isaac John St, Ikeja, Lagos',
            amount: '₦3,500.00',
            bonus: r'+$1.0 bonus',
          ),
        ],
        myDeliveries: [
          RiderJob(
            id: 'ORD-0380',
            pickupName: 'Lagos Fresh Market',
            pickupAddress: 'Commercial Ave, Yaba, Lagos',
            dropoffName: 'Babatunde Raji',
            dropoffAddress: '15 Commercial Ave, Yaba',
            amount: '₦5,200.00',
            bonus: r'+$0.5 bonus',
            status: 'accepted',
          ),
          RiderJob(
            id: 'ORD-0376',
            pickupName: 'Ocean Catch Fish Hub',
            pickupAddress: 'Victoria Island Jetty, Lagos',
            dropoffName: 'Grace Egbede',
            dropoffAddress: '10 Saka Tinubu, VI, Lagos',
            amount: '₦7,000.00',
            bonus: r'+$1.5 bonus',
            status: 'accepted',
          ),
          RiderJob(
            id: 'ORD-0371',
            pickupName: 'Naija Spice Grill',
            pickupAddress: 'Surulere Shopping Mall, Lagos',
            dropoffName: 'Kemi Adebayo',
            dropoffAddress: '22 Bode Thomas, Surulere',
            amount: '₦4,500.00',
            bonus: r'+$0.5 bonus',
            status: 'accepted',
          ),
          RiderJob(
            id: 'ORD-0368',
            pickupName: 'Epe Organic Poultry',
            pickupAddress: 'Expressway, Epe, Lagos',
            dropoffName: 'David Okafor',
            dropoffAddress: 'Chevron Drive, Lekki',
            amount: '₦8,000.00',
            bonus: r'+$2.0 bonus',
            status: 'accepted',
          ),
          RiderJob(
            id: 'ORD-0360',
            pickupName: 'Mama Put Kitchen',
            pickupAddress: 'Obalende Market, Lagos',
            dropoffName: 'Tunde Lawal',
            dropoffAddress: 'Marina Towers, Lagos Island',
            amount: '₦3,000.00',
            bonus: r'+$0.5 bonus',
            status: 'accepted',
          ),
        ],
      );
    });
  }
}
