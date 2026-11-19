import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/theme/app_colors.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';

@immutable
class ProfileState {
  const ProfileState({
    this.displayName = '',
    this.email = '',
    this.phone = '',
    this.avatarUrl,
    this.memberSince = '',
    this.walletBalance = 0.0,
    this.splitRequestsPending = 0,
    this.menuItems = const [],
    this.businessName = 'Green Valley Farm',
    this.ownerName = 'Adaeze Okonkwo',
    this.cacNumber = 'RC 1234567',
    this.taxId = 'TIN-9876543210',
    this.businessAddress = '14 Farm Road, Epe',
    this.businessType = 'Cooperative',
    this.stateName = 'Lagos',
    this.cityArea = 'Surulere',
    this.isUnderReview = true,
    this.isLoading = false,
    this.error,
  });

  final String displayName;
  final String email;
  final String phone;
  final String? avatarUrl;
  final String memberSince;
  final double walletBalance;
  final int splitRequestsPending;
  final List<ProfileMenuItem> menuItems;

  final String businessName;
  final String ownerName;
  final String cacNumber;
  final String taxId;
  final String businessAddress;
  final String businessType;
  final String stateName;
  final String cityArea;
  final bool isUnderReview;

  final bool isLoading;
  final String? error;

  ProfileState copyWith({
    String? displayName,
    String? email,
    String? phone,
    Object? avatarUrl = _sentinel,
    String? memberSince,
    double? walletBalance,
    int? splitRequestsPending,
    List<ProfileMenuItem>? menuItems,
    String? businessName,
    String? ownerName,
    String? cacNumber,
    String? taxId,
    String? businessAddress,
    String? businessType,
    String? stateName,
    String? cityArea,
    bool? isUnderReview,
    bool? isLoading,
    Object? error = _sentinel,
  }) {
    return ProfileState(
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: identical(avatarUrl, _sentinel)
          ? this.avatarUrl
          : avatarUrl as String?,
      memberSince: memberSince ?? this.memberSince,
      walletBalance: walletBalance ?? this.walletBalance,
      splitRequestsPending: splitRequestsPending ?? this.splitRequestsPending,
      menuItems: menuItems ?? this.menuItems,
      businessName: businessName ?? this.businessName,
      ownerName: ownerName ?? this.ownerName,
      cacNumber: cacNumber ?? this.cacNumber,
      taxId: taxId ?? this.taxId,
      businessAddress: businessAddress ?? this.businessAddress,
      businessType: businessType ?? this.businessType,
      stateName: stateName ?? this.stateName,
      cityArea: cityArea ?? this.cityArea,
      isUnderReview: isUnderReview ?? this.isUnderReview,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );
  }
}

const _sentinel = Object();

@immutable
class ProfileMenuItem {
  const ProfileMenuItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBackgroundColor,
    required this.iconColor,
    this.route,
    this.badge,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBackgroundColor;
  final Color iconColor;
  final String? route;
  final String? badge;
}

List<ProfileMenuItem> getProfileMenuItemsForRole(
  UserRole role,
  AppColors colors,
) {
  if (role == UserRole.seller) {
    return [
      ProfileMenuItem(
        id: 'contact_info',
        title: 'Contact Information',
        subtitle: 'Personal and business info',
        icon: PhosphorIcons.clockCounterClockwise(),
        iconBackgroundColor: colors.walletOrangeBg,
        iconColor: colors.walletOrange,
      ),
      ProfileMenuItem(
        id: 'wallet',
        title: 'Vorapicks Wallet',
        subtitle: 'Balance: \$24.50',
        icon: PhosphorIcons.wallet(),
        iconBackgroundColor: colors.walletGreenBg,
        iconColor: colors.walletGreen,
      ),
      ProfileMenuItem(
        id: 'payout',
        title: 'Payout',
        subtitle: 'Bank details information',
        icon: PhosphorIcons.cardholder(),
        iconBackgroundColor: colors.walletPurpleBg,
        iconColor: colors.walletPurple,
      ),
      ProfileMenuItem(
        id: 'help_support',
        title: 'Help & Support',
        subtitle: 'FAQs and live chat',
        icon: PhosphorIcons.headset(),
        iconBackgroundColor: colors.vpLightGrey,
        iconColor: colors.vpIconColor,
      ),
      ProfileMenuItem(
        id: 'switch_role',
        title: 'Switch Account Role',
        subtitle: 'Buyer, Seller, or Rider mode',
        icon: PhosphorIcons.userSwitch(),
        iconBackgroundColor: colors.vpGreenLight,
        iconColor: colors.vpSecondary,
      ),
    ];
  }

  if (role == UserRole.rider) {
    return [
      ProfileMenuItem(
        id: 'contact_info',
        title: 'Contact Information',
        subtitle: 'Personal and rider info',
        icon: PhosphorIcons.clockCounterClockwise(),
        iconBackgroundColor: colors.walletOrangeBg,
        iconColor: colors.walletOrange,
      ),
      ProfileMenuItem(
        id: 'wallet',
        title: 'Vorapicks Wallet',
        subtitle: 'Balance: \$24.50',
        icon: PhosphorIcons.wallet(),
        iconBackgroundColor: colors.walletGreenBg,
        iconColor: colors.walletGreen,
      ),
      ProfileMenuItem(
        id: 'payout',
        title: 'Payout',
        subtitle: 'Bank details information',
        icon: PhosphorIcons.cardholder(),
        iconBackgroundColor: colors.walletPurpleBg,
        iconColor: colors.walletPurple,
      ),
      ProfileMenuItem(
        id: 'help_support',
        title: 'Help & Support',
        subtitle: 'FAQs and live chat',
        icon: PhosphorIcons.headset(),
        iconBackgroundColor: colors.vpLightGrey,
        iconColor: colors.vpIconColor,
      ),
      ProfileMenuItem(
        id: 'switch_role',
        title: 'Switch Account Role',
        subtitle: 'Buyer, Seller, or Rider mode',
        icon: PhosphorIcons.userSwitch(),
        iconBackgroundColor: colors.vpGreenLight,
        iconColor: colors.vpSecondary,
      ),
    ];
  }

  return [
    ProfileMenuItem(
      id: 'order_history',
      title: 'Order History',
      subtitle: 'View all past orders',
      icon: PhosphorIcons.receipt(),
      iconBackgroundColor: colors.walletOrangeBg,
      iconColor: colors.walletOrange,
    ),
    ProfileMenuItem(
      id: 'wallet',
      title: 'Vorapicks Wallet',
      subtitle: 'Balance: ${24.50.naira}',
      icon: PhosphorIcons.wallet(),
      iconBackgroundColor: colors.walletGreenBg,
      iconColor: colors.walletGreen,
    ),
    ProfileMenuItem(
      id: 'group_orders',
      title: 'Group Orders',
      subtitle: 'Split bills & shared carts',
      icon: PhosphorIcons.users(),
      iconBackgroundColor: colors.walletMintBg,
      iconColor: colors.walletTeal,
    ),
    ProfileMenuItem(
      id: 'saved_addresses',
      title: 'Saved Addresses',
      subtitle: '3 saved locations',
      icon: PhosphorIcons.mapPin(),
      iconBackgroundColor: colors.walletTealBg,
      iconColor: colors.walletTealDark,
    ),
    ProfileMenuItem(
      id: 'payment_methods',
      title: 'Payment Methods',
      subtitle: '3 saved methods',
      icon: PhosphorIcons.creditCard(),
      iconBackgroundColor: colors.walletPurpleBg,
      iconColor: colors.walletPurple,
    ),
    ProfileMenuItem(
      id: 'settings',
      title: 'Settings',
      subtitle: 'App preferences and system',
      icon: PhosphorIcons.gear(),
      iconBackgroundColor: colors.vpLightGrey,
      iconColor: colors.vpIconColor,
    ),
    ProfileMenuItem(
      id: 'help_support',
      title: 'Help & Support',
      subtitle: 'FAQs and live chat',
      icon: PhosphorIcons.question(),
      iconBackgroundColor: colors.vpLightGrey,
      iconColor: colors.vpIconColor,
    ),
    ProfileMenuItem(
      id: 'switch_role',
      title: 'Switch Account Role',
      subtitle: 'Buyer, Seller, or Rider mode',
      icon: PhosphorIcons.userSwitch(),
      iconBackgroundColor: colors.vpGreenLight,
      iconColor: colors.vpSecondary,
    ),
  ];
}
