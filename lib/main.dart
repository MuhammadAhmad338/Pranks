import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/View/Splash/View/splash.dart';
import 'package:pranks/Bindings/initialBindings.dart';
import 'package:pranks/Controller/subscriptionController.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final SubscriptionController _subscriptionController =
      Get.put(SubscriptionController(), permanent: true);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _subscriptionController.verifySubscription();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Pranks",
      fallbackLocale: const Locale('en', 'US'),
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.cupertino,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: "Bangers",
        scaffoldBackgroundColor: CColors.creamColor,
        splashFactory: NoSplash.splashFactory,
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.all(CColors.whiteColor),
          trackColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? CColors.switchOnColor
                : const Color(0xFFD9D3E3),
          ),
          trackOutlineColor: WidgetStateProperty.all(CColors.inkColor),
          trackOutlineWidth: WidgetStateProperty.all(2),
          thumbIcon: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? const Icon(Icons.check_rounded,
                    size: 16, color: CColors.switchOnColor)
                : null,
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: CColors.inkColor,
          behavior: SnackBarBehavior.floating,
        ),
      ),
      home: const SplashScreen(),
      initialBinding: Initialbindings(),
    );
  }
}
