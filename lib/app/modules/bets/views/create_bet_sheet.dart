import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/modules/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const _topics = [
  'SPORTS',
  'POLITICS',
  'CRYPTO',
  'ENTERTAINMENT',
  'PUBLIC_ISSUES',
  'OTHER',
];

const _regions = ['GLOBAL', 'NG', 'GB', 'US', 'CA', 'EU'];

/// P4 create sheet — public/private, topic, region, verification (R-025).
Future<void> showMeggramCreateBetSheet() async {
  if (!Get.isRegistered<HomeController>()) {
    Get.snackbar(
      'Create bet',
      'Open Home first, then try again.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.surface,
      colorText: AppColor.textPrimary,
    );
    return;
  }

  final controller = Get.find<HomeController>();
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final stakeCtrl = TextEditingController(text: '10');
  final verifyCtrl = TextEditingController();
  String category = 'SPORTS';
  String country = 'GLOBAL';
  String side = 'BACK';
  bool isPrivate = false;
  bool publiclyVerifiable = true;
  DateTime deadline = DateTime.now().add(const Duration(days: 2));

  await Get.bottomSheet(
    StatefulBuilder(
      builder: (context, setModal) {
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.92,
          ),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          decoration: const BoxDecoration(
            color: AppColor.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Create bet',
                  style: TextStyle(
                    color: AppColor.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Topic, region, and verification stay with the market (R-025).',
                  style: TextStyle(color: AppColor.textSecondary, fontSize: 12),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: titleCtrl,
                  style: const TextStyle(color: AppColor.textPrimary),
                  decoration: _input('Title — e.g. Will Arsenal win Saturday?'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  style: const TextStyle(color: AppColor.textPrimary),
                  decoration: _input('Details & winning conditions'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: DropdownMenu<String>(
                        initialSelection: category,
                        label: const Text('Topic'),
                        dropdownMenuEntries: _topics
                            .map(
                              (t) => DropdownMenuEntry(
                                value: t,
                                label: t.replaceAll('_', ' '),
                              ),
                            )
                            .toList(),
                        onSelected: (v) {
                          if (v != null) setModal(() => category = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownMenu<String>(
                        initialSelection: country,
                        label: const Text('Region'),
                        dropdownMenuEntries: _regions
                            .map(
                              (r) => DropdownMenuEntry(
                                value: r,
                                label: r,
                              ),
                            )
                            .toList(),
                        onSelected: (v) {
                          if (v != null) setModal(() => country = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _SideChip(
                        label: 'Support',
                        selected: side == 'BACK',
                        color: AppColor.actionBack,
                        onTap: () => setModal(() => side = 'BACK'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _SideChip(
                        label: 'Oppose',
                        selected: side == 'OPPOSE',
                        color: AppColor.actionOppose,
                        onTap: () => setModal(() => side = 'OPPOSE'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: stakeCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  style: const TextStyle(color: AppColor.textPrimary),
                  decoration: _input('Your stake'),
                ),
                const SizedBox(height: 10),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Deadline: ${deadline.toLocal().toString().substring(0, 16)}',
                    style: const TextStyle(
                      color: AppColor.textPrimary,
                      fontSize: 13,
                    ),
                  ),
                  trailing: TextButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: deadline,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (picked != null) {
                        setModal(
                          () => deadline = DateTime(
                            picked.year,
                            picked.month,
                            picked.day,
                            23,
                            59,
                          ),
                        );
                      }
                    },
                    child: const Text('Change'),
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Private (invite only)',
                    style: TextStyle(color: AppColor.textPrimary, fontSize: 13),
                  ),
                  value: isPrivate,
                  activeThumbColor: AppColor.brand,
                  onChanged: (v) => setModal(() => isPrivate = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Publicly verifiable result',
                    style: TextStyle(color: AppColor.textPrimary, fontSize: 13),
                  ),
                  value: publiclyVerifiable,
                  activeThumbColor: AppColor.brand,
                  onChanged: (v) => setModal(() => publiclyVerifiable = v),
                ),
                TextField(
                  controller: verifyCtrl,
                  style: const TextStyle(color: AppColor.textPrimary),
                  decoration: _input(
                    publiclyVerifiable
                        ? 'Public source (site / league / news)'
                        : 'Evidence participants should submit',
                  ),
                ),
                const SizedBox(height: 16),
                Obx(() {
                  final busy = controller.isCreatingBet.value;
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.brand,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    onPressed: busy
                        ? null
                        : () async {
                            final title = titleCtrl.text.trim();
                            if (title.isEmpty) return;
                            Get.back();
                            await controller.createBet(
                              title: title,
                              description: descCtrl.text.trim().isEmpty
                                  ? null
                                  : descCtrl.text.trim(),
                              category: category,
                              deadline: deadline,
                              isPrivate: isPrivate,
                              initialStake: double.tryParse(stakeCtrl.text),
                              initialSide: side,
                              country: country,
                              publiclyVerifiable: publiclyVerifiable,
                              verificationNote: verifyCtrl.text.trim().isEmpty
                                  ? null
                                  : verifyCtrl.text.trim(),
                            );
                          },
                    child: Text(
                      busy
                          ? 'Creating…'
                          : (isPrivate ? 'Create private bet' : 'Publish market'),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    ),
    isScrollControlled: true,
  );

  titleCtrl.dispose();
  descCtrl.dispose();
  stakeCtrl.dispose();
  verifyCtrl.dispose();
}

InputDecoration _input(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColor.textDim, fontSize: 13),
    filled: true,
    fillColor: AppColor.surfaceSubtle,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColor.borderSubtle),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColor.borderSubtle),
    ),
  );
}

class _SideChip extends StatelessWidget {
  const _SideChip({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? color.withValues(alpha: 0.2) : AppColor.surfaceSubtle,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? color : AppColor.borderSubtle,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: selected ? color : AppColor.textSecondary,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
