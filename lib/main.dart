import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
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
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: "Bangers",
      ),
      home: const SplashScreen(),
      initialBinding: Initialbindings(),
    );
  }
}
