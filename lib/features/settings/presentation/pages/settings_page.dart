import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_responsive_scroller.dart';
import 'package:vorapicks/features/settings/presentation/widgets/settings_card_container.dart';
import 'package:vorapicks/features/settings/presentation/widgets/settings_nav_tile.dart';
import 'package:vorapicks/features/settings/presentation/widgets/settings_switch_tile.dart';

@RoutePage()
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _orderUpdates = true;
  bool _promotions = true;
  bool _news = false;
  bool _smsAlerts = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  const AppBackButton(),
                  const Gap(16),
                  Text(
                    'Settings',
                    style: context.semiBold24.copyWith(
                      color: context.colors.vpTextColor,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: AppResponsiveScroller(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const Gap(16),
                      // Notifications Section
                      SettingsCardContainer(
                        title: 'Notifications',
                        children: [
                          SettingsSwitchTile(
                            title: 'Order updates',
                            value: _orderUpdates,
                            onChanged: (val) => setState(() => _orderUpdates = val),
                          ),
                          SettingsSwitchTile(
                            title: 'Promotions & deals',
                            value: _promotions,
                            onChanged: (val) => setState(() => _promotions = val),
                          ),
                          SettingsSwitchTile(
                            title: 'Vorapicks news',
                            value: _news,
                            onChanged: (val) => setState(() => _news = val),
                          ),
                          SettingsSwitchTile(
                            title: 'SMS alerts',
                            value: _smsAlerts,
                            onChanged: (val) => setState(() => _smsAlerts = val),
                          ),
                        ],
                      ),
                      const Gap(20),
                      // Security Section
                      SettingsCardContainer(
                        title: 'Security',
                        children: [
                          SettingsNavTile(
                            icon: PhosphorIcons.lockSimple(),
                            title: 'Change Password',
                            subtitle: 'Last changed 30 days ago',
                            onTap: () {},
                          ),
                          SettingsNavTile(
                            icon: PhosphorIcons.fingerprint(),
                            title: 'Biometric Login',
                            subtitle: 'Use fingerprint or face ID',
                            onTap: () {},
                          ),
                          SettingsNavTile(
                            icon: PhosphorIcons.shieldCheck(),
                            title: 'Two-Factor Auth',
                            subtitle: 'SMS verification enabled',
                            onTap: () {},
                          ),
                          SettingsNavTile(
                            icon: PhosphorIcons.lockSimple(),
                            title: 'Security & PIN',
                            subtitle: 'Manage withdrawal PIN and security',
                            onTap: () {
                              context.router.push(const SecurityPinRoute());
                            },
                          ),
                        ],
                      ),
                      const Gap(20),
                      // Help & Support Section
                      SettingsCardContainer(
                        title: 'Help & Support',
                        children: [
                          SettingsNavTile(
                            icon: PhosphorIcons.question(),
                            title: 'FAQs',
                            subtitle: 'Common questions answered',
                            onTap: () {},
                          ),
                          SettingsNavTile(
                            icon: PhosphorIcons.headset(),
                            title: 'Live Chat',
                            subtitle: 'Chat with support',
                            onTap: () {},
                          ),
                          SettingsNavTile(
                            icon: PhosphorIcons.envelopeSimple(),
                            title: 'Email Us',
                            subtitle: 'Send us an email',
                            onTap: () {},
                          ),
                        ],
                      ),
                      const Gap(32),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


