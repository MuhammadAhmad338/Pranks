import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';

class SwitchListTileWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final List<Color> iconGradient;
  final RxBool value;
  final ValueChanged<bool> onChanged;

  const SwitchListTileWidget({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.icon,
    this.iconGradient = CColors.yellowGradient,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: icon == null
              ? null
              : SettingsIconChip(icon: icon!, gradient: iconGradient),
          title: Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 21,
              letterSpacing: 1,
              color: CColors.inkColor,
            ),
          ),
          subtitle: subtitle == null
              ? null
              : Text(
                  subtitle!,
                  style: const TextStyle(
                    fontSize: 14,
                    letterSpacing: 0.5,
                    color: CColors.inkSoftColor,
                  ),
                ),
          onTap: () => onChanged(!value.value),
          trailing: Switch(
            value: value.value,
            onChanged: onChanged,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ));
  }
}

/// Rounded-square gradient icon used at the start of settings rows.
class SettingsIconChip extends StatelessWidget {
  final IconData icon;
  final List<Color> gradient;

  const SettingsIconChip({
    super.key,
    required this.icon,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: CColors.inkColor, width: 2),
      ),
      child: Icon(icon, color: CColors.inkColor, size: 22),
    );
  }
}
