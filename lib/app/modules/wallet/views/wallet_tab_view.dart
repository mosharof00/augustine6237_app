import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/modules/wallet/controllers/wallet_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

String _ngn(String raw) {
  final n = double.tryParse(raw) ?? 0;
  return '₦${n.toStringAsFixed(2)}';
}

/// P5 Wallet tab — NGN balance + ledger (R-011 / R-027 / R-028).
class WalletTabView extends GetView<WalletTabController> {
  const WalletTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColor.background,
      child: Obx(() {
        if (controller.isLoading.value && controller.wallet.value == null) {
          return const Center(
            child: CircularProgressIndicator(color: AppColor.brand),
          );
        }

        final w = controller.wallet.value;
        if (w == null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Couldn’t load wallet',
                  style: TextStyle(
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: controller.refreshAll,
                  child: const Text(
                    'Retry',
                    style: TextStyle(color: AppColor.brand),
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          color: AppColor.brand,
          onRefresh: controller.refreshAll,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColor.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColor.borderSubtle),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AVAILABLE BALANCE',
                      style: TextStyle(
                        color: AppColor.brandAmber,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _ngn(w.balance),
                      style: const TextStyle(
                        color: AppColor.textPrimary,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${w.currency} · Escrow ${_ngn(w.escrowLocked)}',
                      style: const TextStyle(
                        color: AppColor.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    if (w.companyUsdNgnRate != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        'Company FX (USD→NGN): ${w.companyUsdNgnRate}',
                        style: const TextStyle(
                          color: AppColor.textDim,
                          fontSize: 12,
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _StatChip(
                            label: 'Deposited',
                            value: _ngn(w.totalDeposited),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _StatChip(
                            label: 'Withdrawn',
                            value: _ngn(w.totalWithdrawn),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              _AmountCard(
                title: 'Staging credit',
                subtitle: 'Instant NGN for QA — live rails in P10.',
                initialAmount: controller.depositAmount.value,
                onAmountChanged: (v) => controller.depositAmount.value = v,
                buttonLabel: 'Add NGN',
                onPressed: controller.stagingDeposit,
                busy: controller.isBusy.value,
              ),
              const SizedBox(height: 12),
              _AmountCard(
                title: 'Withdraw request',
                subtitle: 'Queued PENDING for admin review.',
                initialAmount: controller.withdrawAmount.value,
                onAmountChanged: (v) => controller.withdrawAmount.value = v,
                buttonLabel: 'Request withdraw',
                onPressed: controller.requestWithdraw,
                busy: controller.isBusy.value,
                showDestination: true,
                onDestinationChanged: (v) => controller.destination.value = v,
              ),
              const SizedBox(height: 18),
              const Text(
                'Ledger',
                style: TextStyle(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 8),
              if (controller.transactions.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'No transactions yet.',
                    style: TextStyle(color: AppColor.textSecondary),
                  ),
                )
              else
                ...controller.transactions.map((tx) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColor.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColor.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tx.type,
                                style: const TextStyle(
                                  color: AppColor.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                tx.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColor.textDim,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              _ngn(tx.amount),
                              style: TextStyle(
                                color: tx.type == 'WITHDRAWAL' ||
                                        tx.type == 'STAKE'
                                    ? AppColor.actionOppose
                                    : AppColor.statusSuccess,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              tx.status,
                              style: const TextStyle(
                                color: AppColor.textDim,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        );
      }),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColor.surfaceSubtle,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColor.textDim, fontSize: 11),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _AmountCard extends StatefulWidget {
  const _AmountCard({
    required this.title,
    required this.subtitle,
    required this.initialAmount,
    required this.onAmountChanged,
    required this.buttonLabel,
    required this.onPressed,
    required this.busy,
    this.showDestination = false,
    this.onDestinationChanged,
  });

  final String title;
  final String subtitle;
  final String initialAmount;
  final ValueChanged<String> onAmountChanged;
  final String buttonLabel;
  final VoidCallback onPressed;
  final bool busy;
  final bool showDestination;
  final ValueChanged<String>? onDestinationChanged;

  @override
  State<_AmountCard> createState() => _AmountCardState();
}

class _AmountCardState extends State<_AmountCard> {
  late final TextEditingController _amount;
  late final TextEditingController _dest;

  @override
  void initState() {
    super.initState();
    _amount = TextEditingController(text: widget.initialAmount);
    _dest = TextEditingController();
  }

  @override
  void dispose() {
    _amount.dispose();
    _dest.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColor.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.subtitle,
            style: const TextStyle(color: AppColor.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _amount,
            onChanged: widget.onAmountChanged,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(color: AppColor.textPrimary),
            decoration: InputDecoration(
              hintText: 'Amount (NGN)',
              hintStyle: const TextStyle(color: AppColor.textDim),
              filled: true,
              fillColor: AppColor.surfaceSubtle,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          if (widget.showDestination && widget.onDestinationChanged != null) ...[
            const SizedBox(height: 8),
            TextField(
              controller: _dest,
              onChanged: widget.onDestinationChanged,
              style: const TextStyle(color: AppColor.textPrimary),
              decoration: InputDecoration(
                hintText: 'Bank account / payout note',
                hintStyle: const TextStyle(color: AppColor.textDim),
                filled: true,
                fillColor: AppColor.surfaceSubtle,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: widget.busy ? null : widget.onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.brand,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: Text(
              widget.busy ? 'Working…' : widget.buttonLabel,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
