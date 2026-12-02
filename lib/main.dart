import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'dart:io' show Platform;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'firebase_options.dart';
import 'core/services/language_service.dart';
import 'core/services/storage_service.dart';
import 'core/services/in_app_update_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_service.dart';
import 'core/constants/app_colors.dart';
import 'core/router/app_router.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint("Handling a background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase başlat
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Arka plan mesaj handler — Web'de Service Worker kullanılır, burada sadece mobile
  if (!kIsWeb) {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  // Durum çubuğu yönetimi ThemeService tarafından yapılıyor
  // EdgeToEdge aktif edilerek Android 10+ için siyah navigasyon bar engellenir
  if (!kIsWeb && Platform.isAndroid) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  // Servisleri başlat
  final storage = StorageService();
  await storage.init();

  final lang = LanguageService(storage);
  final themeService = ThemeService(storage);

  runApp(DayTrackApp(storage: storage, lang: lang, themeService: themeService));
}

class DayTrackApp extends StatefulWidget {
  final StorageService storage;
  final LanguageService lang;
  final ThemeService themeService;

  const DayTrackApp({
    super.key,
    required this.storage,
    required this.lang,
    required this.themeService,
  });

  @override
  State<DayTrackApp> createState() => _DayTrackAppState();
}

class _DayTrackAppState extends State<DayTrackApp> {
  @override
  void initState() {
    super.initState();
    // Dil ve Tema değişiminde rebuild
    widget.lang.addListener(_onRebuild);
    widget.themeService.addListener(_onRebuild);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      InAppUpdateService.checkForUpdate();
    });
  }

  @override
  void dispose() {
    widget.lang.removeListener(_onRebuild);
    widget.themeService.removeListener(_onRebuild);
    super.dispose();
  }

  void _onRebuild() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final bool isLight = AppColors.background.computeLuminance() > 0.5;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColors.background,
        statusBarIconBrightness: isLight ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: isLight ? Brightness.dark : Brightness.light,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarContrastEnforced: false,
      ),
      child: MaterialApp(
        navigatorKey: appNavigatorKey,
        title: 'WP Sayım',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        builder: (context, child) {
          if (child == null) return const SizedBox.shrink();
          // Yalnızca Android APK'da sistem navigasyon çubuğunun altında içerik kalmasını önle (Web PWA etkilenmez)
          if (!kIsWeb && Platform.isAndroid) {
            return ColoredBox(
              color: AppColors.background,
              child: SafeArea(
                top: false,
                left: false,
                right: false,
                bottom: true,
                child: child,
              ),
            );
          }
          return child;
        },
        home: AppRouter(
          storage: widget.storage,
          lang: widget.lang,
          themeService: widget.themeService,
        ),
      ),
    );
  }
}
