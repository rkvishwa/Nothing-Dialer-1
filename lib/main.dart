import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_localized_locales/flutter_localized_locales.dart';
import 'package:nothing_glyph_interface/nothing_glyph_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/dialer_shell.dart';
import 'screens/default_dialer_screen.dart';
import 'services/app_locale.dart';
import 'services/app_font_config.dart';
import 'services/app_font_size_config.dart';
import 'services/app_fonts.dart';
import 'services/call_history_display_settings.dart';
import 'services/contact_photo_picker_recovery.dart';
import 'services/contact_avatar_size.dart';
import 'services/contact_photo_style.dart';
import 'services/dialer_launch_prefs.dart';
import 'services/contact_sync_listener.dart';
import 'services/favourites_manager.dart';
import 'services/noto_font_pack.dart';
import 'services/sim_icon_colors.dart';
import 'services/theme_colors.dart';

const String _glyphChannel = 'nothing_dialer/glyph';
const String _controlChannel = 'nothing_dialer/control';
const String _torchChannelName = 'nothing_dialer/torch';

final MethodChannel _torchMethodChannel = MethodChannel(_torchChannelName);

final NothingGlyphInterface _glyph = NothingGlyphInterface();

/// Shared notifiers — listened to ONCE in [_NothingDialerAppState._initGlyph].
final ValueNotifier<bool> glyphConnectedNotifier = ValueNotifier(false);
final ValueNotifier<bool> isPhone1Notifier = ValueNotifier(false);

/// Glyph settings controlled from HomeScreen.
final ValueNotifier<String> themeModeNotifier = ValueNotifier('system');
final ValueNotifier<Color> lightBgColorNotifier = ValueNotifier<Color>(
  kDefaultLightBg,
);
final ValueNotifier<Color> darkBgColorNotifier = ValueNotifier<Color>(
  kDefaultDarkBg,
);
final ValueNotifier<Color> lightAccentColorNotifier = ValueNotifier<Color>(
  kDefaultLightAccent,
);
final ValueNotifier<Color> darkAccentColorNotifier = ValueNotifier<Color>(
  kDefaultDarkAccent,
);

/// Per-SIM badge fills on Recents (light/dark); missing color keeps outline.
final ValueNotifier<SimIconColorsState> simIconColorsNotifier =
    ValueNotifier<SimIconColorsState>(SimIconColorsState.empty);

final ValueNotifier<bool> glyphEnabledNotifier = ValueNotifier(true);
final ValueNotifier<String> glyphAnimationStyleNotifier = ValueNotifier(
  'Breath & Progress',
);
final ValueNotifier<int> glyphC1C4IntervalNotifier = ValueNotifier(1000);
final ValueNotifier<int> glyphCustomIntervalNotifier = ValueNotifier(1500);
final ValueNotifier<List<String>> glyphCustomChannelsNotifier = ValueNotifier([
  'A1',
  'B1',
  'C-All',
  'D-All',
  'E1',
]);
final ValueNotifier<int> glyphBreathProgressDurationNotifier = ValueNotifier(
  65000,
);
final ValueNotifier<int> glyphBreathProgressIntervalNotifier = ValueNotifier(
  100,
);

/// In-Call settings controlled from HomeScreen.
final ValueNotifier<String> inCallAnimationStyleNotifier = ValueNotifier(
  'Breath & Progress',
);
final ValueNotifier<int> inCallC1C4IntervalNotifier = ValueNotifier(1000);
final ValueNotifier<int> inCallCustomIntervalNotifier = ValueNotifier(1500);
final ValueNotifier<List<String>> inCallCustomChannelsNotifier = ValueNotifier([
  'A1',
  'B1',
  'C-All',
  'D-All',
  'E1',
]);
final ValueNotifier<int> inCallBreathProgressDurationNotifier = ValueNotifier(
  65000,
);
final ValueNotifier<int> inCallBreathProgressIntervalNotifier = ValueNotifier(
  100,
);

/// Default Dialer status
final ValueNotifier<bool> isDefaultDialerNotifier = ValueNotifier(true);

/// Ongoing call banner (pushed from native [GlyphInCallService]; also synced on resume).
final ValueNotifier<Map<dynamic, dynamic>?> dialerCallStateNotifier =
    ValueNotifier<Map<dynamic, dynamic>?>(null);

final ValueNotifier<String?> openDialpadRequestNotifier = ValueNotifier(null);
final ValueNotifier<int> recentsRefreshTickNotifier = ValueNotifier(0);
final ValueNotifier<int> contactsRefreshTickNotifier = ValueNotifier(0);
final ValueNotifier<int> clearRecentsSearchTickNotifier = ValueNotifier(0);
final ValueNotifier<int> clearContactsSearchTickNotifier = ValueNotifier(0);
final ValueNotifier<bool> recentsSearchActiveNotifier = ValueNotifier(false);
final ValueNotifier<bool> contactsSearchActiveNotifier = ValueNotifier(false);

/// Recents "Frequently contacted" section (max 0 = off)
final ValueNotifier<String> frequentContactsPeriodNotifier = ValueNotifier(
  'year',
);
final ValueNotifier<int> frequentContactsMaxNotifier = ValueNotifier(5);

/// Recents filter: `all` | `missed` | `contacts` | `non_contacts`
final ValueNotifier<String> recentsFilterNotifier = ValueNotifier('all');

/// When true, Recents search also shows matching address-book contacts below call results.
final ValueNotifier<bool> recentsSearchShowContactsNotifier = ValueNotifier(
  true,
);

/// When true, the Contacts list includes mail-synced people with no phone number.
final ValueNotifier<bool> showMailSyncedContactsNotifier = ValueNotifier(false);

/// Torch blink (independent of Glyph): `off` | `interval`
final ValueNotifier<String> torchIncomingModeNotifier = ValueNotifier('off');
final ValueNotifier<int> torchIncomingIntervalNotifier = ValueNotifier(500);
final ValueNotifier<String> torchOutgoingModeNotifier = ValueNotifier('off');
final ValueNotifier<int> torchOutgoingIntervalNotifier = ValueNotifier(500);
final ValueNotifier<String> torchOngoingModeNotifier = ValueNotifier('off');
final ValueNotifier<int> torchOngoingIntervalNotifier = ValueNotifier(500);

/// `system` or BCP-47 tag (e.g. `hi`, `pt_BR`).
final ValueNotifier<String> localeNotifier = ValueNotifier(kAppLocaleSystem);

final ValueNotifier<AppFontConfig> fontConfigNotifier =
    ValueNotifier<AppFontConfig>(AppFontConfig.defaults);

final ValueNotifier<AppFontSizeConfig> fontSizeConfigNotifier =
    ValueNotifier<AppFontSizeConfig>(AppFontSizeConfig.defaults);

/// Contact photo display: off | avatar | fullscreen.
final ValueNotifier<ContactPhotoMode> contactPhotoModeNotifier =
    ValueNotifier<ContactPhotoMode>(kDefaultContactPhotoMode);

final ValueNotifier<ContactPhotoFullscreenPlacement>
    contactPhotoFullscreenPlacementNotifier =
        ValueNotifier<ContactPhotoFullscreenPlacement>(
          kDefaultContactPhotoFullscreenPlacement,
        );

/// Avatar clip shape when photos are shown.
final ValueNotifier<ContactAvatarShape> contactAvatarShapeNotifier =
    ValueNotifier<ContactAvatarShape>(kDefaultContactAvatarShape);

/// Avatar visual style (normal vs pixelated).
final ValueNotifier<ContactAvatarStyle> contactAvatarStyleNotifier =
    ValueNotifier<ContactAvatarStyle>(kDefaultContactAvatarStyle);

/// Whether Recents shows contact photos (requires global photos on).
final ValueNotifier<bool> recentsShowContactPhotosNotifier =
    ValueNotifier<bool>(kDefaultRecentsShowContactPhotos);

/// Avatar clip shape on Recents when photos are enabled there.
final ValueNotifier<ContactAvatarShape> recentsContactAvatarShapeNotifier =
    ValueNotifier<ContactAvatarShape>(kDefaultRecentsContactAvatarShape);

/// Avatar visual style on Recents when photos are enabled there.
final ValueNotifier<ContactAvatarStyle> recentsContactAvatarStyleNotifier =
    ValueNotifier<ContactAvatarStyle>(kDefaultRecentsContactAvatarStyle);

final ValueNotifier<double> contactAvatarSizeScaleNotifier =
    ValueNotifier<double>(kDefaultAvatarSizeScale);

final ValueNotifier<double> recentsAvatarSizeScaleNotifier =
    ValueNotifier<double>(kDefaultAvatarSizeScale);

final ValueNotifier<bool> openDialpadOnLaunchNotifier = ValueNotifier(false);

final ValueNotifier<CallHistoryViewMode> callHistoryViewModeNotifier =
    ValueNotifier<CallHistoryViewMode>(kDefaultCallHistoryViewMode);

final ValueNotifier<CallTimeFormat> callTimeFormatNotifier =
    ValueNotifier<CallTimeFormat>(kDefaultCallTimeFormat);

bool get _glyphConnected => glyphConnectedNotifier.value;
bool get _isPhone1 => isPhone1Notifier.value;
bool get _glyphEnabled => glyphEnabledNotifier.value;
String get _glyphAnimationStyle => glyphAnimationStyleNotifier.value;
int get _glyphC1C4Interval => glyphC1C4IntervalNotifier.value;
int get _glyphCustomInterval => glyphCustomIntervalNotifier.value;
List<String> get _glyphCustomChannels => glyphCustomChannelsNotifier.value;
int get _glyphBreathProgressDuration =>
    glyphBreathProgressDurationNotifier.value;
int get _glyphBreathProgressInterval =>
    glyphBreathProgressIntervalNotifier.value;

String get _inCallAnimationStyle => inCallAnimationStyleNotifier.value;
int get _inCallC1C4Interval => inCallC1C4IntervalNotifier.value;
int get _inCallCustomInterval => inCallCustomIntervalNotifier.value;
List<String> get _inCallCustomChannels => inCallCustomChannelsNotifier.value;
int get _inCallBreathProgressDuration =>
    inCallBreathProgressDurationNotifier.value;
int get _inCallBreathProgressInterval =>
    inCallBreathProgressIntervalNotifier.value;

/// 0 = feature off. Migrates from legacy `frequent_contacts_enabled` when max unset.
int _loadFrequentContactsMax(SharedPreferences prefs) {
  final stored = prefs.getInt('frequent_contacts_max');
  if (stored != null) return stored.clamp(0, 20);
  if (prefs.getBool('frequent_contacts_enabled') == false) return 0;
  return 5;
}

/// Loads SharedPreferences-backed settings before first frame (fast path).
Future<void> loadAppSettingsFromPrefs() async {
  final prefs = await SharedPreferences.getInstance();
  themeModeNotifier.value = prefs.getString('theme_mode') ?? 'system';
  lightBgColorNotifier.value = Color(
    prefs.getInt('light_bg_color') ?? colorToArgb32(kDefaultLightBg),
  );
  darkBgColorNotifier.value = Color(
    prefs.getInt('dark_bg_color') ?? colorToArgb32(kDefaultDarkBg),
  );
  lightAccentColorNotifier.value = Color(
    prefs.getInt('light_accent_color') ?? colorToArgb32(kDefaultLightAccent),
  );
  darkAccentColorNotifier.value = Color(
    prefs.getInt('dark_accent_color') ?? colorToArgb32(kDefaultDarkAccent),
  );
  simIconColorsNotifier.value = SimIconColorsState(
    byIndex: await loadSimIconColorsFromPrefs(prefs),
  );
  glyphAnimationStyleNotifier.value =
      prefs.getString('glyph_animation_style') ?? 'Breath & Progress';
  glyphC1C4IntervalNotifier.value = prefs.getInt('glyph_c1c4_interval') ?? 1000;
  glyphCustomIntervalNotifier.value =
      prefs.getInt('glyph_custom_interval') ?? 1500;
  glyphCustomChannelsNotifier.value =
      prefs.getStringList('glyph_custom_channels') ??
      ['A1', 'B1', 'C-All', 'D-All', 'E1'];
  glyphBreathProgressDurationNotifier.value =
      prefs.getInt('glyph_breath_progress_duration') ?? 65000;
  glyphBreathProgressIntervalNotifier.value =
      prefs.getInt('glyph_breath_progress_interval') ?? 100;

  inCallAnimationStyleNotifier.value =
      prefs.getString('in_call_animation_style') ?? 'Breath & Progress';
  inCallC1C4IntervalNotifier.value =
      prefs.getInt('in_call_c1c4_interval') ?? 1000;
  inCallCustomIntervalNotifier.value =
      prefs.getInt('in_call_custom_interval') ?? 1500;
  inCallCustomChannelsNotifier.value =
      prefs.getStringList('in_call_custom_channels') ??
      ['A1', 'B1', 'C-All', 'D-All', 'E1'];
  inCallBreathProgressDurationNotifier.value =
      prefs.getInt('in_call_breath_progress_duration') ?? 65000;
  inCallBreathProgressIntervalNotifier.value =
      prefs.getInt('in_call_breath_progress_interval') ?? 100;

  frequentContactsPeriodNotifier.value =
      prefs.getString('frequent_contacts_period') ?? 'year';
  frequentContactsMaxNotifier.value = _loadFrequentContactsMax(prefs);

  recentsFilterNotifier.value = prefs.getString('recents_filter') ?? 'all';

  recentsSearchShowContactsNotifier.value =
      prefs.getBool('recents_search_show_contacts') ?? true;

  showMailSyncedContactsNotifier.value =
      prefs.getBool('show_mail_synced_contacts') ?? false;

  final storedDeleteColor = prefs.getInt(kDialpadDeleteColorKey);
  dialpadDeleteColorNotifier.value = storedDeleteColor == null
      ? null
      : Color(storedDeleteColor);
  dialpadDeleteSizeScaleNotifier.value = loadDialpadDeleteSizeScale(
    prefs.getDouble(kDialpadDeleteSizeScaleKey),
  );

  var torchIncomingMode = prefs.getString('torch_incoming_mode') ?? 'off';
  if (torchIncomingMode != 'off' && torchIncomingMode != 'interval') {
    torchIncomingMode = 'interval';
    await prefs.setString('torch_incoming_mode', torchIncomingMode);
  }
  torchIncomingModeNotifier.value = torchIncomingMode;
  torchIncomingIntervalNotifier.value =
      (prefs.getInt('torch_incoming_interval') ?? 500).clamp(100, 3000);
  torchOutgoingModeNotifier.value =
      prefs.getString('torch_outgoing_mode') ?? 'off';
  torchOutgoingIntervalNotifier.value =
      (prefs.getInt('torch_outgoing_interval') ?? 500).clamp(100, 3000);
  torchOngoingModeNotifier.value =
      prefs.getString('torch_ongoing_mode') ?? 'off';
  torchOngoingIntervalNotifier.value =
      (prefs.getInt('torch_ongoing_interval') ?? 500).clamp(100, 3000);

  final stored = prefs.getString(kAppLocalePrefKey) ?? kAppLocaleSystem;
  final normalized = normalizeLocalePref(stored);
  if (normalized != stored) {
    await prefs.setString(kAppLocalePrefKey, normalized);
  }
  localeNotifier.value = normalized;

  fontConfigNotifier.value = AppFontConfig.fromPrefString(
    prefs.getString(kFontConfigPrefKey),
  );
  fontSizeConfigNotifier.value = AppFontSizeConfig.fromPrefString(
    prefs.getString(kFontSizeConfigPrefKey),
  );

  contactPhotoModeNotifier.value = ContactPhotoMode.fromPref(
    prefs.getString(kContactPhotoModePrefKey),
  );
  contactPhotoFullscreenPlacementNotifier.value =
      ContactPhotoFullscreenPlacement.fromPref(
    prefs.getString(kContactPhotoFullscreenPlacementPrefKey),
  );
  contactAvatarShapeNotifier.value = ContactAvatarShape.fromPref(
    prefs.getString(kContactAvatarShapePrefKey),
  );
  contactAvatarStyleNotifier.value = ContactAvatarStyle.fromPref(
    prefs.getString(kContactAvatarStylePrefKey),
  );
  recentsShowContactPhotosNotifier.value =
      prefs.getBool(kRecentsShowContactPhotosPrefKey) ??
      kDefaultRecentsShowContactPhotos;
  recentsContactAvatarShapeNotifier.value = ContactAvatarShape.fromPref(
    prefs.getString(kRecentsContactAvatarShapePrefKey),
  );
  recentsContactAvatarStyleNotifier.value = ContactAvatarStyle.fromPref(
    prefs.getString(kRecentsContactAvatarStylePrefKey),
  );
  contactAvatarSizeScaleNotifier.value = loadAvatarSizeScaleFromPrefs(
    prefs.getDouble(kContactAvatarSizeScalePrefKey),
  );
  recentsAvatarSizeScaleNotifier.value = loadAvatarSizeScaleFromPrefs(
    prefs.getDouble(kRecentsAvatarSizeScalePrefKey),
  );
  openDialpadOnLaunchNotifier.value =
      prefs.getBool(kOpenDialpadOnLaunchPrefKey) ?? false;
  callHistoryViewModeNotifier.value = loadCallHistoryViewModeFromPrefs(prefs);
  callTimeFormatNotifier.value = loadCallTimeFormatFromPrefs(prefs);
  callHistoryViewModeNotifier.value = loadCallHistoryViewModeFromPrefs(prefs);
  callTimeFormatNotifier.value = loadCallTimeFormatFromPrefs(prefs);

  await NotoFontPack.loadReadyFlag();
  if (NotoFontPack.ready.value ||
      fontConfigNotifier.value.defaultChoice == DialerFontChoice.noto) {
    // Warm cache in background; UI still works offline with system fallbacks.
    unawaited(NotoFontPack.ensureDownloaded());
  }

  await FavouritesManager.load();
}

/// Loads installed SIMs so Recents can map call-log labels to per-SIM colors.
Future<void> refreshSimIconColorSims() async {
  try {
    final raw = await const MethodChannel(
      'nothing_dialer/control',
    ).invokeMethod<List<dynamic>>('getSimCards');
    final sims = parseSimCards(raw);
    final current = simIconColorsNotifier.value;
    simIconColorsNotifier.value = current.copyWith(sims: sims);
  } catch (_) {
    // READ_PHONE_STATE / Telecom may be unavailable during early startup.
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterContacts.config.includeNonVisibleOnAndroid = true;
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  await loadAppSettingsFromPrefs();
  runApp(const NothingDialerApp());
}

class NothingDialerApp extends StatefulWidget {
  const NothingDialerApp({super.key});

  @override
  State<NothingDialerApp> createState() => _NothingDialerAppState();
}

class _NothingDialerAppState extends State<NothingDialerApp> {
  static const _glyphMethodChannel = MethodChannel(_glyphChannel);
  static const _controlMethodChannel = MethodChannel(_controlChannel);

  /// Tracked so we can cancel before re-subscribing on hot-restart cycles.
  StreamSubscription<bool>? _glyphSubscription;

  @override
  void initState() {
    super.initState();
    _listenForGlyphCommands();
    ContactSyncListener.start();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_initGlyphService());
      unawaited(refreshSimIconColorSims());
      unawaited(ContactPhotoPickerRecovery.recoverLostSelection());
    });
  }

  /// Glyph binding + default-dialer check after first frame (needs MethodChannel).
  Future<void> _initGlyphService() async {
    await _glyphSubscription?.cancel();

    try {
      isDefaultDialerNotifier.value =
          await _controlMethodChannel.invokeMethod<bool>('isDefaultDialer') ??
          true;
    } catch (e) {
      debugPrint('Error checking default dialer on start: $e');
    }

    var isNothingDevice = false;
    try {
      isNothingDevice =
          await _controlMethodChannel.invokeMethod<bool>('isNothingDevice') ??
          false;
    } catch (e) {
      debugPrint('isNothingDevice check failed: $e');
    }

    if (!isNothingDevice) {
      isPhone1Notifier.value = false;
      glyphConnectedNotifier.value = false;
      return;
    }

    try {
      isPhone1Notifier.value = await _glyph.is20111() ?? false;
    } catch (e) {
      debugPrint('Glyph is20111 check failed: $e');
      isPhone1Notifier.value = false;
    }

    try {
      await _glyph.init();
    } catch (e) {
      debugPrint('Glyph init failed: $e');
      glyphConnectedNotifier.value = false;
      return;
    }

    _glyphSubscription = _glyph.onServiceConnection.listen((bool connected) {
      glyphConnectedNotifier.value = connected;
    });
  }

  void _listenForGlyphCommands() {
    _glyphMethodChannel.setMethodCallHandler((MethodCall call) async {
      print('Dialer: Received method call (glyph) - ${call.method}');
      switch (call.method) {
        case 'lightsOnOutgoing':
          await _triggerGlyphLights(isOutgoing: true);
          await _triggerTorch('outgoing');
        case 'lightsOnActiveCall':
          await _triggerGlyphLights(isActiveCall: true);
          await _triggerTorch('ongoing');
        case 'lightsOnIncoming':
        case 'lightsOn':
          await _triggerGlyphLights();
          await _triggerTorch('incoming');
        case 'lightsOff':
          await _turnOffGlyphLights();
          await _stopTorch();
          break;
      }
    });

    _controlMethodChannel.setMethodCallHandler((MethodCall call) async {
      print('Dialer: Received method call (control) - ${call.method}');
      switch (call.method) {
        case 'onDefaultDialerStatus':
          isDefaultDialerNotifier.value = call.arguments as bool;
          break;
        case 'openDialpad':
          final number = (call.arguments as String?) ?? '';
          openDialpadRequestNotifier.value = number;
          break;
        case 'onCallStateChanged':
          final raw = call.arguments;
          if (raw == null) {
            dialerCallStateNotifier.value = null;
          } else if (raw is Map) {
            dialerCallStateNotifier.value = Map<dynamic, dynamic>.from(raw);
          }
          break;
      }
    });
  }

  @override
  void dispose() {
    _glyphSubscription?.cancel();
    ContactSyncListener.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        themeModeNotifier,
        lightBgColorNotifier,
        darkBgColorNotifier,
        lightAccentColorNotifier,
        darkAccentColorNotifier,
        localeNotifier,
        fontConfigNotifier,
        fontSizeConfigNotifier,
      ]),
      builder: (context, _) {
        final themeStr = themeModeNotifier.value;
        final lightBg = lightBgColorNotifier.value;
        final darkBg = darkBgColorNotifier.value;
        final lightPrimary = lightAccentColorNotifier.value;
        final darkPrimary = darkAccentColorNotifier.value;
        ThemeMode themeMode;
        switch (themeStr) {
          case 'light':
            themeMode = ThemeMode.light;
            break;
          case 'dark':
            themeMode = ThemeMode.dark;
            break;
          default:
            themeMode = ThemeMode.system;
            break;
        }
        final lightScheme = buildColorSchemeForDialer(
          background: lightBg,
          accent: lightPrimary,
          brightness: Brightness.light,
        );

        final darkScheme = buildColorSchemeForDialer(
          background: darkBg,
          accent: darkPrimary,
          brightness: Brightness.dark,
        );

        final fontConfig = fontConfigNotifier.value;
        final fontSizeConfig = fontSizeConfigNotifier.value;
        final lightBase = ThemeData(
          useMaterial3: true,
          colorScheme: lightScheme,
        ).textTheme;
        final darkBase = ThemeData(
          useMaterial3: true,
          colorScheme: darkScheme,
        ).textTheme;

        final platformLocale =
            WidgetsBinding.instance.platformDispatcher.locale;
        final explicitLocale = localeFromPref(localeNotifier.value);
        final resolvedLocale = explicitLocale != null
            ? resolveSupportedAppLocale(explicitLocale)
            : resolveSupportedAppLocale(platformLocale);
        final appTitle = lookupAppLocalizations(resolvedLocale).appTitle;

        return MaterialApp(
          title: appTitle,
          debugShowCheckedModeBanner: false,
          locale: explicitLocale != null
              ? resolveSupportedAppLocale(explicitLocale)
              : null,
          localeResolutionCallback: (locale, _) {
            if (locale == null) return const Locale('en');
            return resolveSupportedAppLocale(locale);
          },
          localizationsDelegates: [
            AppLocalizations.delegate,
            LocaleNamesLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          // Dialer chrome stays LTR (nav, lists, settings, FAB). Locale still
          // drives translations; Hebrew/Arabic glyphs keep correct bidi order.
          builder: (context, child) {
            return Directionality(
              textDirection: TextDirection.ltr,
              child: child ?? const SizedBox.shrink(),
            );
          },
          themeMode: themeMode,
          theme: ThemeData(
            colorScheme: lightScheme,
            scaffoldBackgroundColor: lightBg,
            useMaterial3: true,
            textTheme: buildDialerTextTheme(
              config: fontConfig,
              colorScheme: lightScheme,
              base: lightBase,
              sizeConfig: fontSizeConfig,
            ),
          ),
          darkTheme: ThemeData(
            colorScheme: darkScheme,
            scaffoldBackgroundColor: darkBg,
            useMaterial3: true,
            textTheme: buildDialerTextTheme(
              config: fontConfig,
              colorScheme: darkScheme,
              base: darkBase,
              sizeConfig: fontSizeConfig,
            ),
          ),
          home: ValueListenableBuilder<bool>(
            valueListenable: isDefaultDialerNotifier,
            builder: (context, isDefault, _) {
              if (!isDefault) {
                return const DefaultDialerScreen();
              }
              return DialerShell(
                glyphConnectedNotifier: glyphConnectedNotifier,
                isPhone1Notifier: isPhone1Notifier,
                glyphEnabledNotifier: glyphEnabledNotifier,
              );
            },
          ),
        );
      },
    );
  }
}

// ── Torch blink (native CameraManager) ────────────────────────────────────────

Future<void> _triggerTorch(String kind) async {
  try {
    late final String mode;
    late final int intervalMs;
    if (kind == 'incoming') {
      mode = torchIncomingModeNotifier.value;
      intervalMs = torchIncomingIntervalNotifier.value;
    } else if (kind == 'outgoing') {
      mode = torchOutgoingModeNotifier.value;
      intervalMs = torchOutgoingIntervalNotifier.value;
    } else if (kind == 'ongoing') {
      mode = torchOngoingModeNotifier.value;
      intervalMs = torchOngoingIntervalNotifier.value;
    } else {
      return;
    }
    if (mode != 'interval') return;
    await _torchMethodChannel.invokeMethod<void>('torchStartInterval', {
      'intervalMs': intervalMs,
    });
  } catch (e) {
    debugPrint('Dialer: _triggerTorch error - $e');
  }
}

Future<void> _stopTorch() async {
  try {
    await _torchMethodChannel.invokeMethod<void>('torchStop');
  } catch (e) {
    debugPrint('Dialer: _stopTorch error - $e');
  }
}

// ── Glyph helpers ─────────────────────────────────────────────────────────────

bool _glyphAnimRunning = false;
int _animSequenceId = 0;
int _currentProgress = 0;
Timer? _progressTimer;

Future<void> _triggerGlyphLights({
  bool isOutgoing = false,
  bool isActiveCall = false,
}) async {
  if (!_glyphConnected || !_glyphEnabled) return;

  _glyphAnimRunning = true;
  _animSequenceId++;
  final currentSeq = _animSequenceId;

  _runAnimationLoop(
    currentSeq,
    isOutgoing: isOutgoing,
    isActiveCall: isActiveCall,
  );

  if (isOutgoing) {
    _startProgressAnimation(currentSeq);
  }
}

Future<void> _startProgressAnimation(int seqId) async {
  // We don't use a separate timer anymore, everything runs in the main loop for outgoing calls
}

Future<void> _runAnimationLoop(
  int seqId, {
  bool isOutgoing = false,
  bool isActiveCall = false,
}) async {
  final style = isActiveCall ? _inCallAnimationStyle : _glyphAnimationStyle;

  switch (style) {
    case 'None':
      await _glyph.turnOff();
      break;
    case 'Breath & Progress':
      if (isOutgoing) {
        await _runBreathAndProgressLoop(seqId, isActiveCall: isActiveCall);
      } else {
        await _runHardwareBreathingLoop(seqId);
      }
      break;
    case 'Accumulate':
      await _runC1C4AddLoop(seqId, isActiveCall: isActiveCall);
      break;
    case 'Single':
      await _runC1C4SingleLoop(seqId, isActiveCall: isActiveCall);
      break;
    case 'Breath':
    case 'Custom Breath':
      await _runCustomBreathLoop(seqId, isActiveCall: isActiveCall);
      break;
    case 'Steady':
      await _runSteadyHoldLoop(seqId, isActiveCall: isActiveCall);
      break;
    default:
      await _runHardwareBreathingLoop(seqId);
      break;
  }
}

Future<void> _runBreathAndProgressLoop(
  int seqId, {
  bool isActiveCall = false,
}) async {
  int elapsedMillis = 0;
  final durationMillis = isActiveCall
      ? _inCallBreathProgressDuration
      : _glyphBreathProgressDuration;
  final interval = isActiveCall
      ? _inCallBreathProgressInterval
      : _glyphBreathProgressInterval;

  while (_glyphAnimRunning && _animSequenceId == seqId) {
    try {
      final builderOn = GlyphFrameBuilder();
      final builderOff = GlyphFrameBuilder();

      if (_isPhone1) {
        builderOn
            .buildChannelA()
            .buildChannelB()
            .buildChannelC()
            .buildChannelE();
        builderOn.buildChannel(NothingPhone1.d1_1);
        builderOff.buildChannel(NothingPhone1.d1_1);
      } else {
        builderOn.buildChannelA();
        builderOff.buildChannelA();
      }

      while (_glyphAnimRunning &&
          _animSequenceId == seqId &&
          elapsedMillis <= durationMillis) {
        await _glyph.buildGlyphFrame(builderOn.build());
        for (int i = 0; i < 15; i++) {
          if (!_glyphAnimRunning || _animSequenceId != seqId) break;
          _currentProgress = ((elapsedMillis / durationMillis) * 100)
              .clamp(0, 100)
              .toInt();
          await _glyph.displayProgressAndToggle(_currentProgress);
          await Future.delayed(Duration(milliseconds: interval));
          elapsedMillis += interval;
        }

        if (!_glyphAnimRunning || _animSequenceId != seqId) break;

        await _glyph.buildGlyphFrame(builderOff.build());
        for (int i = 0; i < 10; i++) {
          if (!_glyphAnimRunning || _animSequenceId != seqId) break;
          _currentProgress = ((elapsedMillis / durationMillis) * 100)
              .clamp(0, 100)
              .toInt();
          await _glyph.displayProgressAndToggle(_currentProgress);
          await Future.delayed(Duration(milliseconds: interval));
          elapsedMillis += interval;
        }
      }

      if (_glyphAnimRunning && _animSequenceId == seqId) {
        await _glyph.buildGlyphFrame(builderOn.build());
        await _glyph.displayProgressAndToggle(100);
        await Future.delayed(const Duration(milliseconds: 500));
      }
    } catch (e) {
      print('Dialer: breath/progress animation error - $e');
      await Future.delayed(const Duration(seconds: 1));
    }
  }
}

Future<void> _runC1C4AddLoop(int seqId, {bool isActiveCall = false}) async {
  if (!_isPhone1) return _runHardwareBreathingLoop(seqId);

  final List<List<int>> stages = [
    [NothingPhone1.c2],
    [NothingPhone1.c2, NothingPhone1.c1],
    [NothingPhone1.c2, NothingPhone1.c1, NothingPhone1.c4],
    [NothingPhone1.c2, NothingPhone1.c1, NothingPhone1.c4, NothingPhone1.c3],
    [], // Zero state
  ];

  int stageIdx = 0;
  final interval = isActiveCall ? _inCallC1C4Interval : _glyphC1C4Interval;

  while (_glyphAnimRunning && _animSequenceId == seqId) {
    try {
      if (stages[stageIdx].isEmpty) {
        await _glyph.turnOff();
      } else {
        final builder = GlyphFrameBuilder();
        for (final ch in stages[stageIdx]) {
          builder.buildChannel(ch);
        }
        await _glyph.buildGlyphFrame(builder.build());
        if (!_glyphAnimRunning || _animSequenceId != seqId) return;
        await _glyph.toggle();
      }

      await Future.delayed(Duration(milliseconds: interval));

      stageIdx = (stageIdx + 1) % stages.length;
    } catch (e) {
      print('Dialer: c1c4 add animation error - $e');
      await Future.delayed(const Duration(seconds: 1));
    }
  }
}

Future<void> _runC1C4SingleLoop(int seqId, {bool isActiveCall = false}) async {
  if (!_isPhone1) return _runHardwareBreathingLoop(seqId);

  final List<int> channels = [
    NothingPhone1.c2,
    NothingPhone1.c1,
    NothingPhone1.c4,
    NothingPhone1.c3,
  ];

  int stageIdx = 0;
  final interval = isActiveCall ? _inCallC1C4Interval : _glyphC1C4Interval;

  while (_glyphAnimRunning && _animSequenceId == seqId) {
    try {
      final builder = GlyphFrameBuilder();
      builder.buildChannel(channels[stageIdx]);

      await _glyph.buildGlyphFrame(builder.build());
      if (!_glyphAnimRunning || _animSequenceId != seqId) return;
      await _glyph.toggle();

      await Future.delayed(Duration(milliseconds: interval));

      stageIdx = (stageIdx + 1) % channels.length;
    } catch (e) {
      print('Dialer: c1c4 single animation error - $e');
      await Future.delayed(const Duration(seconds: 1));
    }
  }
}

void _applyCustomChannelsToBuilder(
  GlyphFrameBuilder builder,
  List<String> channels,
) {
  if (_isPhone1) {
    if (channels.contains('A1')) builder.buildChannelA();
    if (channels.contains('B1')) builder.buildChannelB();
    if (channels.contains('C-All')) builder.buildChannelC();
    if (channels.contains('E1')) builder.buildChannelE();
    if (channels.contains('D-All')) {
      builder.buildChannel(NothingPhone1.d1_1);
      builder.buildChannel(NothingPhone1.d1_2);
      builder.buildChannel(NothingPhone1.d1_3);
      builder.buildChannel(NothingPhone1.d1_4);
      builder.buildChannel(NothingPhone1.d1_5);
      builder.buildChannel(NothingPhone1.d1_6);
      builder.buildChannel(NothingPhone1.d1_7);
      builder.buildChannel(NothingPhone1.d1_8);
    }
  } else {
    builder.buildChannelA();
  }
}

Future<void> _runSteadyHoldLoop(int seqId, {bool isActiveCall = false}) async {
  final channels = isActiveCall ? _inCallCustomChannels : _glyphCustomChannels;

  if (channels.isEmpty) {
    await _glyph.turnOff();
    while (_glyphAnimRunning && _animSequenceId == seqId) {
      await Future.delayed(const Duration(milliseconds: 500));
    }
    return;
  }

  try {
    final builder = GlyphFrameBuilder();
    _applyCustomChannelsToBuilder(builder, channels);
    await _glyph.buildGlyphFrame(builder.build());
    if (!_glyphAnimRunning || _animSequenceId != seqId) return;
    await _glyph.toggle();
  } catch (e) {
    print('Dialer: steady hold animation error - $e');
  }

  while (_glyphAnimRunning && _animSequenceId == seqId) {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}

Future<void> _runCustomBreathLoop(
  int seqId, {
  bool isActiveCall = false,
}) async {
  while (_glyphAnimRunning && _animSequenceId == seqId) {
    try {
      final interval = isActiveCall
          ? _inCallCustomInterval
          : _glyphCustomInterval;
      final channels = isActiveCall
          ? _inCallCustomChannels
          : _glyphCustomChannels;

      if (channels.isEmpty) {
        await _runHardwareBreathingLoop(seqId);
        return;
      }

      final builder = GlyphFrameBuilder();
      _applyCustomChannelsToBuilder(builder, channels);

      builder.buildPeriod(interval);
      builder.buildCycles(1);
      int offInterval = interval < 500 ? interval : (interval ~/ 2);
      builder.buildInterval(offInterval);

      await _glyph.buildGlyphFrame(builder.build());
      if (!_glyphAnimRunning || _animSequenceId != seqId) return;
      await _glyph.toggle();

      // Wait for the ON duration
      await Future.delayed(Duration(milliseconds: interval));

      if (!_glyphAnimRunning || _animSequenceId != seqId) return;
      await _glyph.turnOff();

      // Wait for the OFF duration before pulsing again
      await Future.delayed(Duration(milliseconds: offInterval));
    } catch (e) {
      print('Dialer: custom breath animation error - $e');
      await Future.delayed(const Duration(seconds: 1));
    }
  }
}

Future<void> _runHardwareBreathingLoop(int seqId) async {
  while (_glyphAnimRunning && _animSequenceId == seqId) {
    try {
      // Build a frame with hardware breathing parameters
      final builder = GlyphFrameBuilder();
      if (_isPhone1) {
        builder.buildChannelA().buildChannelB().buildChannelC().buildChannelE();
        builder.buildChannel(NothingPhone1.d1_1);
        builder.buildChannel(NothingPhone1.d1_2);
        builder.buildChannel(NothingPhone1.d1_3);
        builder.buildChannel(NothingPhone1.d1_4);
        builder.buildChannel(NothingPhone1.d1_5);
        builder.buildChannel(NothingPhone1.d1_6);
        builder.buildChannel(NothingPhone1.d1_7);
        builder.buildChannel(NothingPhone1.d1_8);
      } else {
        builder.buildChannelA();
      }
      builder.buildPeriod(1500); // 1.5s breathe
      builder.buildCycles(1);
      builder.buildInterval(500);
      await _glyph.buildGlyphFrame(builder.build());

      if (!_glyphAnimRunning || _animSequenceId != seqId) return;
      await _glyph.toggle();

      await Future.delayed(const Duration(milliseconds: 2000));

      if (!_glyphAnimRunning || _animSequenceId != seqId) return;
      await _glyph.turnOff();
      await Future.delayed(const Duration(milliseconds: 1000));
    } catch (e) {
      print('Dialer: hardware animation loop error - $e');
      await Future.delayed(const Duration(seconds: 1));
    }
  }
}

Future<void> _turnOffGlyphLights() async {
  _glyphAnimRunning = false;
  _animSequenceId++;
  _progressTimer?.cancel();
  _progressTimer = null;
  _currentProgress = 0;

  if (!_glyphConnected) return;
  try {
    await _glyph.turnOff();
  } catch (e) {
    print('Dialer: _turnOffGlyphLights error - $e');
  }
}
