import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:get_storage/get_storage.dart';

class SubscriptionController extends GetxController {
  final isLoading = true.obs;
  final isSubscribed = false.obs;
  final offerings = Rxn<Offerings>();

  // Track the premium status
  final hasPremium = false.obs;

  // TEMPORARY: Set to true to bypass subscription for testing
  static const bool bypassSubscriptionForTesting = false;

  // Storage key constants
  static const String _keyIsPremium = 'is_premium';

  // Local storage instance
  final _storage = GetStorage();

  // List of premium prank types - you can adjust this as needed
  final premiumPrankTypes = <String>[
    'Fart Sound',
    'Gun Sound',
    'Burp Sound',
    'Tazer Sound',
  ].obs;

  // Entitlement identifier in RevenueCat
  static const String entitlementId = 'premium';

  @override
  void onInit() {
    super.onInit();
    _loadSavedSubscriptionState();
    initPurchases();
  }

  /// Loads the saved subscription state from local storage
  void _loadSavedSubscriptionState() {
    final savedPremiumStatus = _storage.read<bool>(_keyIsPremium);
    if (savedPremiumStatus != null) {
      hasPremium.value = savedPremiumStatus;
      isSubscribed.value = savedPremiumStatus;
      debugPrint('Loaded saved subscription state: $savedPremiumStatus');
    }
  }

  /// Saves the current subscription state to local storage
  void _saveSubscriptionState() {
    _storage.write(_keyIsPremium, hasPremium.value);
    debugPrint('Saved subscription state: ${hasPremium.value}');
  }

  /// Helper to check if entitlement is active
  bool _checkIsEntitled(CustomerInfo customerInfo) {
    if (bypassSubscriptionForTesting) {
      debugPrint('⚠️ SUBSCRIPTION BYPASS ACTIVE - All features unlocked');
      return true;
    }
    return customerInfo.entitlements.all[entitlementId]?.isActive ??
        customerInfo.entitlements.all['gold']?.isActive ??
        false;
  }

  Future<void> initPurchases() async {
    isLoading.value = true;

    try {
      await Purchases.setLogLevel(kDebugMode ? LogLevel.debug : LogLevel.error);

      // RevenueCat API Key (supports Android / iOS)
      String apiKey = 'goog_FJFozujwLDkGNBZHdgkNFbABgLy';
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        apiKey = 'appl_FJFozujwLDkGNBZHdgkNFbABgLy';
      }

      await Purchases.configure(PurchasesConfiguration(apiKey));

      // Listen to real-time subscription changes
      Purchases.addCustomerInfoUpdateListener((customerInfo) {
        final isPro = _checkIsEntitled(customerInfo);
        isSubscribed.value = isPro;
        hasPremium.value = isPro;
        _saveSubscriptionState();
      });

      // Update purchase status from server
      await _updatePurchaseStatus();

      await _loadOfferings();
    } catch (e) {
      debugPrint('Error initializing purchases: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _updatePurchaseStatus() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      final isPro = _checkIsEntitled(customerInfo);

      // Update the subscription status
      isSubscribed.value = isPro;
      hasPremium.value = isPro;

      // Save the updated state to local storage
      _saveSubscriptionState();
    } catch (e) {
      debugPrint('Error checking purchase status: $e');
    }
  }

  Future<void> _loadOfferings() async {
    try {
      offerings.value = await Purchases.getOfferings();

      // Debug: Log all available packages
      final currentOffering = offerings.value?.current;
      if (currentOffering != null) {
        debugPrint('=== OFFERING DEBUG ===');
        debugPrint('Offering ID: ${currentOffering.identifier}');
        debugPrint(
            'Available packages count: ${currentOffering.availablePackages.length}');
        for (var i = 0; i < currentOffering.availablePackages.length; i++) {
          final pkg = currentOffering.availablePackages[i];
          debugPrint('Package $i: ${pkg.identifier}');
          debugPrint('  Product ID: ${pkg.storeProduct.identifier}');
          debugPrint('  Title: ${pkg.storeProduct.title}');
          debugPrint('  Price: ${pkg.storeProduct.priceString}');
          debugPrint('  Type: ${pkg.packageType}');
        }
        debugPrint('=== END OFFERING DEBUG ===');
      } else {
        debugPrint('No current offering found');
      }

      // Debug: Check all offerings (not just current)
      final allOfferings = offerings.value?.all;
      if (allOfferings != null) {
        debugPrint('=== ALL OFFERINGS ===');
        allOfferings.forEach((key, offering) {
          debugPrint(
              'Offering: $key (packages: ${offering.availablePackages.length})');
          offering.availablePackages.forEach((pkg) {
            debugPrint(
                '  - ${pkg.identifier}: ${pkg.storeProduct.priceString}');
          });
        });
        debugPrint('=== END ALL OFFERINGS ===');
      }
    } catch (e) {
      debugPrint('Error loading offerings: $e');
    }
  }

  Future<void> purchasePackage(Package package) async {
    try {
      isLoading.value = true;
      final purchaseResult = await Purchases.purchasePackage(package);

      final isPro = _checkIsEntitled(purchaseResult.customerInfo);

      isSubscribed.value = isPro;
      hasPremium.value = isPro;

      // Save the updated state to local storage
      _saveSubscriptionState();

      if (isPro) {
        Get.snackbar(
          'Success!',
          'You now have full access to all prank sounds!',
          backgroundColor: const Color(0xFFD4EDDA),
          colorText: const Color(0xFF155724),
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(12),
        );
      }
    } catch (e) {
      debugPrint('Error during purchase: $e');
      Get.snackbar(
        'Purchase Failed',
        'Could not complete purchase. Please try again.',
        backgroundColor: const Color(0xFFF8D7DA),
        colorText: const Color(0xFF721C24),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(12),
      );
    } finally {
      isLoading.value = false;
    }
  }

  bool isPrankLocked(String prankType) {
    if (bypassSubscriptionForTesting) {
      debugPrint('⚠️ SUBSCRIPTION BYPASS - Unlocking: $prankType');
      return false;
    }
    if (hasPremium.value) return false;

    return premiumPrankTypes.contains(prankType);
  }

  void restorePurchases() async {
    try {
      isLoading.value = true;
      final customerInfo = await Purchases.restorePurchases();
      final isPro = _checkIsEntitled(customerInfo);

      isSubscribed.value = isPro;
      hasPremium.value = isPro;

      // Save the updated state to local storage
      _saveSubscriptionState();

      if (isPro) {
        Get.snackbar(
          'Purchases Restored',
          'Your premium access has been restored!',
          backgroundColor: const Color(0xFFD4EDDA),
          colorText: const Color(0xFF155724),
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(12),
        );
      } else {
        Get.snackbar(
          'No Purchases Found',
          'No active premium subscription found to restore.',
          backgroundColor: const Color(0xFFFFF3CD),
          colorText: const Color(0xFF856404),
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(12),
        );
      }
    } catch (e) {
      debugPrint('Error restoring purchases: $e');
      Get.snackbar(
        'Restore Failed',
        'Could not restore purchases. Please try again.',
        backgroundColor: const Color(0xFFF8D7DA),
        colorText: const Color(0xFF721C24),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(12),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Verify subscription status with the server periodically or on app resume
  Future<void> verifySubscription() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      final isPro = _checkIsEntitled(customerInfo);

      if (isPro != hasPremium.value) {
        // Server status is different from local status
        isSubscribed.value = isPro;
        hasPremium.value = isPro;
        _saveSubscriptionState();
      }
    } catch (e) {
      debugPrint('Error verifying subscription: $e');
    }
  }
}
