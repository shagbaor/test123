import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/profile/models/profile_state.dart';
import 'package:vorapicks/features/profile/presentation/providers/profile_notifier.dart';
import 'package:vorapicks/features/profile/presentation/sheets/edit_profile_sheet.dart';
import 'package:vorapicks/features/profile/presentation/widgets/header_icon_button.dart';
import 'package:vorapicks/features/profile/presentation/widgets/profile_header.dart';
import 'package:vorapicks/features/profile/presentation/widgets/profile_menu_tile.dart';
import 'package:vorapicks/features/profile/presentation/widgets/profile_skeleton.dart';
import 'package:vorapicks/features/profile/presentation/widgets/split_requests_banner.dart';
import 'package:vorapicks/features/profile/presentation/widgets/under_review_banner.dart';

@RoutePage()
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(profileProvider);
    final role = ref.watch(appAuthStateProvider).selectedRole ?? UserRole.buyer;
    final menuItems = getProfileMenuItemsForRole(role, context.colors);

    return Scaffold(
      body: SafeArea(
        child: state.isLoading
            ? const ProfileSkeleton()
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          'My Account',
                          style: context.semiBold20,
                        ),
                        const Spacer(),
                        HeaderIconButton(
                          icon: PhosphorIcons.squaresFour(),
                          badgeCount: state.splitRequestsPending,
                          onTap: () {},
                        ),
                        const Gap(8),
                        GestureDetector(
                          onTap: () {
                            context.router.push(const WalletRoute());
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: context.colors.walletGreenBg,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  PhosphorIcons.wallet(),
                                  color: context.colors.vpGreen,
                                  size: 16,
                                ),
                                const Gap(6),
                                Text(
                                  '\$24.50',
                                  style: context.semiBold16.copyWith(
                                    color: context.colors.vpTextColor,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(16),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        ProfileHeader(
                          onEditTap: () {
                            if (role == UserRole.seller) {
                              context.router.push(const EditcontactinfoRoute());
                            } else {
                              context.showBottomSheet(
                                child: const EditProfileSheet(),
                              );
                            }
                          },
                        ),
                        const Gap(20),
                        if (role == UserRole.seller)
                          const UnderReviewBanner()
                        else if (state.splitRequestsPending > 0)
                          SplitRequestsBanner(pendingCount: state.splitRequestsPending),
                        const Gap(20),
                        for (final item in menuItems) ...[
                          ProfileMenuTile(
                            item: item,
                            onTap: () {
                              if (item.id == 'contact_info') {
                                context.router.push(const EditcontactinfoRoute());
                              } else if (item.id == 'wallet') {
                                context.router.push(const WalletRoute());
                              } else if (item.id == 'payment_methods' || item.id == 'payout') {
                                context.router.push(
                                  const SavedPaymentMethodsRoute(),
                                );
                              } else if (item.id == 'saved_addresses') {
                                context.router.push(
                                  const SavedAddressesRoute(),
                                );
                              } else if (item.id == 'switch_role') {
                                context.router.push(
                                  const RoleSelectionRoute(),
                                );
                              } else if (item.id == 'settings' || item.id == 'help_support') {
                                context.router.push(
                                  const SettingsRoute(),
                                );
                              }
                            },
                          ),
                          if (item != menuItems.last) const Gap(12),
                        ],
                        const Gap(24),
                        AppButton.secondary(
                          text: 'Sign Out',
                          icon: Icon(
                            PhosphorIcons.signOut(),
                            color: context.colors.vpRed,
                            size: 20,
                          ),
                          foregroundColor: context.colors.vpRed,
                          backgroundColor: Colors.transparent,
                          borderSide: BorderSide(
                            color: context.colors.vpRed.withValues(alpha: 0.3),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          onPressed: () {
                            ref.read(authNotifier.notifier).signOut();
                          },
                        ),
                        const Gap(24),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

