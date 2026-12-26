import 'package:expense_tracker/Features/settings/presentation/views/widgets/settings_tile.dart';
import 'package:expense_tracker/core/widgets/section_divider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class GeneralSection extends StatelessWidget {
  const GeneralSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          SettingsTile(
            icon: FontAwesomeIcons.moneyBill1,
            title: 'Budget',
            value: 'EGP 13,500',
            onTap: () {},
          ),
          const SectionDivider(),
          SettingsTile(
            icon: FontAwesomeIcons.tableCellsLarge,
            title: 'Categories',
            value: '8 categories',
            onTap: () {},
          ),
          const SectionDivider(),
          SettingsTile(
            icon: FontAwesomeIcons.wallet,
            title: 'Currency',
            value: 'EGP',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
