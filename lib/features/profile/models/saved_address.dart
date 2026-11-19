import 'package:flutter/widgets.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

enum AddressIconType { home, office, heart }

@immutable
class SavedAddress {
  const SavedAddress({
    required this.id,
    required this.label,
    required this.street,
    required this.cityState,
    required this.iconType,
    this.isDefault = false,
  });

  final String id;
  final String label;
  final String street;
  final String cityState;
  final AddressIconType iconType;
  final bool isDefault;

  IconData get icon => switch (iconType) {
        AddressIconType.home => PhosphorIcons.house(),
        AddressIconType.office => PhosphorIcons.buildings(),
        AddressIconType.heart => PhosphorIcons.heart(),
      };

  SavedAddress copyWith({
    String? id,
    String? label,
    String? street,
    String? cityState,
    AddressIconType? iconType,
    bool? isDefault,
  }) {
    return SavedAddress(
      id: id ?? this.id,
      label: label ?? this.label,
      street: street ?? this.street,
      cityState: cityState ?? this.cityState,
      iconType: iconType ?? this.iconType,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
