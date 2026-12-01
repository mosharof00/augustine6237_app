import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/data/models/wallet_models/wallet_model.dart';
import 'package:augustine6237/app/data/repositories/wallet_repository.dart';
import 'package:augustine6237/app/global/widgets/global_snackbar.dart';
import 'package:get/get.dart';

class WalletTabController extends GetxController {
  final IWalletRepository _repo;

  WalletTabController({IWalletRepository? walletRepository})
      : _repo = walletRepository ?? Get.find<IWalletRepository>();

  final wallet = Rxn<WalletModel>();
  final transactions = <WalletTransactionModel>[].obs;
  final isLoading = false.obs;
  final isBusy = false.obs;
  final depositAmount = '5000'.obs;
  final withdrawAmount = '1000'.obs;
  final destination = ''.obs;

  @override
  void onInit() {
    super.onInit();
    refreshAll();
  }

  Future<void> refreshAll() async {
    isLoading.value = true;
    try {
      final w = await _repo.getWallet();
      wallet.value = w;
      final txs = await _repo.getTransactions();
      transactions.assignAll(txs);
    } catch (_) {
      // Non-blocking — UI shows empty/error state via null wallet
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> stagingDeposit() async {
    final amount = double.tryParse(depositAmount.value) ?? 0;
    if (amount <= 0 || isBusy.value) return;
    try {
      isBusy.value = true;
      await _repo.deposit(
        amount: amount,
        paymentMethod: 'STAGING_CREDIT',
        description: 'Staging NGN top-up',
      );
      globalSnackBar(
        title: 'Credited',
        message: '₦${amount.toStringAsFixed(2)} added (staging).',
        backgroundColor: AppColor.statusSuccess,
      );
      await refreshAll();
    } catch (e) {
      globalSnackBar(
        title: 'Deposit failed',
        message: e.toString(),
        backgroundColor: AppColor.error,
      );
    } finally {
      isBusy.value = false;
    }
  }

  Future<void> requestWithdraw() async {
    final amount = double.tryParse(withdrawAmount.value) ?? 0;
    if (amount <= 0 || isBusy.value) return;
    try {
      isBusy.value = true;
      await _repo.withdraw(
        amount: amount,
        payoutMethod: 'BANK_TRANSFER',
        destinationDetails:
            destination.value.trim().isEmpty ? null : destination.value.trim(),
      );
      globalSnackBar(
        title: 'Withdrawal queued',
        message: '₦${amount.toStringAsFixed(2)} pending admin review.',
        backgroundColor: AppColor.statusPending,
      );
      await refreshAll();
    } catch (e) {
      globalSnackBar(
        title: 'Withdraw failed',
        message: e.toString(),
        backgroundColor: AppColor.error,
      );
    } finally {
      isBusy.value = false;
    }
  }
}
