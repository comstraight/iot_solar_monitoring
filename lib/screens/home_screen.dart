import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Screen Imports
import 'login_screen.dart';
import 'analytics_screen.dart';
import 'notification_screen.dart';
import 'initial_setup_screen.dart';
import 'settings_screen.dart';
import 'monitoring_screen.dart';

/// Type definitions to prevent generic angle-bracket stripping issues
typedef SystemDocumentSnapshot = DocumentSnapshot<Map<String, dynamic>>;
typedef SystemJsonMap = Map<String, dynamic>;

/// Centralized UI Colors
abstract class _AppColors {
  static const Color darkGreen = Color(0xFF092508);
  static const Color midGreen = Color(0xFF20831B);
  static const Color borderGreen = Color(0xFF20341E);
  static const Color backgroundWhite = Colors.white;
  static const Color cardShadow = Colors.grey;
  static const Color textBlack = Colors.black;
  static const Color textBlack87 = Colors.black87;
  static const Color textGrey = Colors.grey;
  static final Color textGrey500 = Colors.grey.shade500;
  static const Color textSubtleGrey = Color(0xFF6B7280);
  static const Color textDarkGrey = Color(0xFF374151);
  static const Color textPrimaryDark = Color(0xFF111827);
  static const Color drawerBgGrey = Color(0xFFF3F4F6);
  static const Color drawerBorderGrey = Color(0xFFE5E7EB);
  static const Color activeIndicatorGreen = Color(0xFF22C55E);
  static const Color destructiveRed = Color(0xFFDC2626);
  static const Color boltYellow = Colors.yellow;
  static const Color iconWhite = Colors.white;
}

/// Centralized Text & Asset Paths
abstract class _AppStrings {
  static const String timeRangeToday = 'Today';
  static const String timeRangeThisWeek = 'This Week';
  static const String timeRangeThisMonth = 'This Month';
  static const String timeRangeThisYear = 'This Year';
  static const String filterViewAll = 'View All';

  static const String peakOutputLabel = 'Peak Output';
  static const String estimatedSavingsLabel = 'Estimated Savings';
  static const String unitKwhLower = 'kW/h';
  static const String unitKwhUpper = 'KW/H';
  static const String currencySymbol = '₱';
  static const String monitoringTitle = 'Monitoring';
  static const String sortByLabel = 'sort by ';
  static const String totalGeneratedLabel = 'Total Generated';
  static const String individualValueLabel = 'Individual Value';

  static const String noPanelsRegistered =
      'No solar panels registered for your account.';
  static const String noGroupsAvailable = 'No groups available.';
  static const String noPanelsFoundInGroup = 'No panels found in this group.';
  static const String noPanelsInThisGroup = 'No panels in this group.';
  static const String unnamedGroup = 'Unnamed Group';
  static const String unnamedPanel = 'Unnamed Panel';

  static const String menuHeader = 'Menu';
  static const String sectionDashboards = 'DASHBOARDS';
  static const String menuOverview = 'Overview';
  static const String menuMetrics = 'Metrics';
  static const String sectionSetup = 'SETUP';
  static const String menuAddSetup = 'Add a Setup';
  static const String sectionSettingsAccount = 'SETTINGS AND ACCOUNT';
  static const String menuSettings = 'Settings';
  static const String menuLogOut = 'Log Out';
  static const String appVersion = 'v1.0.2 • Solar Monitoring';

  static const String houseDashAsset = 'assets/images/house_top_dash.png';
}

/// Centralized Layout Dimensions & Magic Numbers
abstract class _AppDimensions {
  static const double dashboardHeight = 230.0;
  static const double metricCardHeight = 120.0;
  static const double panelMetricCardHeight = 100.0;
  static const double appBarHeight = 70.0;
  static const double appBarButtonSize = 40.0;
  static const double drawerHeaderIconSize = 42.0;

  static const double cardWidthFactorMetric = 0.46;
  static const double cardWidthFactorPanel = 0.93;

  static const double fontExtraLarge = 36.0;
  static const double fontHeaderLarge = 35.0;
  static const double fontValueLarge = 30.0;
  static const double fontTitleLarge = 21.0;
  static const double fontSectionTitle = 20.0;
  static const double fontHeaderMedium = 18.0;
  static const double fontDrawerMenu = 16.0;
  static const double fontCardTitle = 15.0;
  static const double fontBodyMedium = 13.0;
  static const double fontSubtitle = 12.0;
  static const double fontBodySmall = 11.0;
  static const double fontSectionHeader = 10.0;
  static const double fontCaption = 9.0;

  static const double iconSizeExtraLarge = 27.0;
  static const double iconSizeLarge = 24.0;
  static const double iconSizeMediumLarge = 23.0;
  static const double iconSizeMedium = 22.0;
  static const double iconSizeStandard = 20.0;
  static const double iconSizeDrawer = 18.0;
  static const double iconSizeSmall = 14.0;
  static const double iconSizeExtraSmall = 13.0;

  static const double radiusDashboard = 20.0;
  static const double radiusDropdown = 20.0;
  static const double radiusDropdownMenu = 16.0;
  static const double radiusDropdownFilter = 12.0;
  static const double radiusCard = 10.0;
  static const double radiusBadge = 6.0;
  static const double radiusIndicatorDot = 6.0;

  static const double spacingExtraLarge = 32.0;
  static const double spacingLarge = 24.0;
  static const double spacingMedium = 16.0;
  static const double spacingStandard = 15.0;
  static const double spacingSmall = 10.0;
  static const double spacingTiny = 8.0;
  static const double spacingMicro = 4.0;

  static const double borderWidthStandard = 1.5;
  static const double borderWidthThick = 2.5;

  static const double shadowAlphaCard = 0.2;
  static const double shadowAlphaBadge = 0.25;
  static const double shadowAlphaIconBg = 0.1;
}

/// Centralized Firestore Collection Names & Field Constants
abstract class _AppFirestore {
  static const String collectionSystemStatus = 'system_status';
  static const String docCurrent = 'current';

  static const String collectionUsers = 'users';
  static const String collectionAnalytics = 'analytics';
  static const String collectionDaily = 'daily';
  static const String collectionWeekly = 'weekly';
  static const String collectionAnnually = 'annually';

  static const String fallbackSystemDoc = 'solar_system_01';
  static const String userDocPrefix = 'user_';

  static const String fieldPairedDevices = 'pairedDevices';
  static const String fieldTotalKwh = 'totalKwh';
  static const String fieldBars = 'bars';
  static const String fieldRawKwh = 'raw_kwh';
  static const String fieldVal = 'val';

  static const String fieldBattery = 'battery';
  static const String fieldBatterySoc = 'battery_soc';
  static const String fieldSoc = 'soc';
  static const String fieldTotalKwhToday = 'total_kwh_today';
  static const String fieldTotalGeneratedKwh = 'total_generated_kwh';
  static const String fieldPeakOutputKw = 'peak_output_kw';
  static const String fieldPeakPower = 'peak_power';
  static const String fieldEstimatedSavingsPhp = 'estimated_savings_php';
  static const String fieldEstimatedSavings = 'estimated_savings';
  static const String fieldSavingsPhp = 'savings_php';

  static const String fieldGroups = 'groups';
  static const String fieldPanels = 'panels';
  static const String fieldOwnerUid = 'owner_uid';
  static const String fieldOwnerUidCamel = 'ownerUid';
  static const String fieldGroupName = 'group_name';
  static const String fieldName = 'name';
  static const String fieldGroupOrder = 'group_order';
  static const String fieldOrder = 'order';
  static const String fieldPanelOrder = 'panel_order';
  static const String fieldGroup = 'group';
  static const String fieldSensorData = 'sensor_data';
  static const String fieldOutputPowerW = 'output_power_w';
  static const String fieldPowerKwh = 'power_kwh';
  static const String fieldPowerW = 'power_w';
  static const String fieldPower = 'power';
}

class HomeScreen extends StatefulWidget {
  final int currentPercentage;
  final int cardCount;

  const HomeScreen({
    super.key,
    required this.currentPercentage,
    required this.cardCount,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Dropdown States
  String selectedTimeRange = _AppStrings.timeRangeThisWeek;
  String selectedFilter = _AppStrings.filterViewAll;

  final List<String> timeRanges = [
    _AppStrings.timeRangeToday,
    _AppStrings.timeRangeThisWeek,
    _AppStrings.timeRangeThisMonth,
    _AppStrings.timeRangeThisYear,
  ];

  // Cached Telemetry Stream Instance (system_status/current document)
  late final Stream<SystemDocumentSnapshot> _telemetryStream;

  // Active subscriptions for aggregated time-range totals across candidate targets
  final List<StreamSubscription<SystemDocumentSnapshot>>
  _analyticsSubscriptions = [];
  String _lastAnalyticsSignature = '';

  // Active subscriptions for persistent custom panel names from devices collection
  final List<StreamSubscription<SystemDocumentSnapshot>>
  _deviceNameSubscriptions = [];
  String _lastDeviceNamesSignature = '';
  Map<String, String> _devicePanelNames = {};
  Map<String, String> _sitePanelNames = {};
  final Map<String, String> _localRenamedPanels = {};

  // Active subscription for user profile pairedDevices
  StreamSubscription<SystemDocumentSnapshot>? _userSubscription;

  // Real-time listener for user's claimed sites from aggregators collection
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _sitesSubscription;
  Map<String, String> _connectedSitesMap = {};
  Set<String> _userDetectedPanels = {};
  Map<String, String> _panelToAggregatorMap = {};
  Set<String> _telemetryPanelIds = {};

  List<String> _userPairedDevices = [];

  // Real-time listener state for pre-aggregated time-range totals & peaks
  double _aggregatedTotalKwh = 0.0;
  double _aggregatedPeakOutputKw = 0.0;
  Map<String, double> _panelTimeRangeKwh = {};

  @override
  void initState() {
    super.initState();
    _telemetryStream = FirebaseFirestore.instance
        .collection(_AppFirestore.collectionSystemStatus)
        .doc(_AppFirestore.docCurrent)
        .snapshots(includeMetadataChanges: false);

    _listenToUserDoc();
    _listenToSitesCollection();
    _listenToAggregatedTotals();
  }

  @override
  void dispose() {
    for (final sub in _analyticsSubscriptions) {
      sub.cancel();
    }
    _analyticsSubscriptions.clear();
    for (final sub in _deviceNameSubscriptions) {
      sub.cancel();
    }
    _deviceNameSubscriptions.clear();
    _userSubscription?.cancel();
    _sitesSubscription?.cancel();
    super.dispose();
  }

  /// Listens to user's claimed OrangePis / Sites from aggregators collection
  void _listenToSitesCollection() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    _sitesSubscription = FirebaseFirestore.instance
        .collection('aggregators')
        .where('owner_uid', isEqualTo: user.uid)
        .snapshots()
        .listen((snapshot) {
          if (mounted) {
            final Map<String, String> siteMap = {};
            final Set<String> detectedPanels = {};
            final Map<String, String> panelToAgg = {};
            final Map<String, String> sitePanelNames = {};

            for (int i = 0; i < snapshot.docs.length; i++) {
              final doc = snapshot.docs[i];
              final data = doc.data();
              final rawName = data['aggregator_name']?.toString();
              final siteName =
                  (rawName != null &&
                      rawName.trim().isNotEmpty &&
                      rawName != 'Orangepi Device')
                  ? rawName
                  : 'Site ${i + 1}';
              siteMap[doc.id] = siteName;

              final List<dynamic> panels =
                  data['detected_panels'] as List<dynamic>? ?? [];
              for (var p in panels) {
                final pStr = p.toString();
                if (pStr.trim().isNotEmpty) {
                  detectedPanels.add(pStr);
                  panelToAgg[pStr] = doc.id;
                }
              }

              final rawPanelNames = _asMap(data['panel_names']);
              if (rawPanelNames.isNotEmpty) {
                rawPanelNames.forEach((k, v) {
                  final keyStr = k.toString().trim();
                  final valStr = v?.toString().trim() ?? '';
                  if (keyStr.isNotEmpty && valStr.isNotEmpty) {
                    sitePanelNames[keyStr] = valStr;
                  }
                });
              }
            }
            setState(() {
              _connectedSitesMap = siteMap;
              _userDetectedPanels = detectedPanels;
              _panelToAggregatorMap = panelToAgg;
              _sitePanelNames = sitePanelNames;
            });
            _listenToDeviceNames();
            _listenToAggregatedTotals();
          }
        });
  }

  /// Real-time listener for current user's document to get paired device IDs
  void _listenToUserDoc() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    _userSubscription = FirebaseFirestore.instance
        .collection(_AppFirestore.collectionUsers)
        .doc(user.uid)
        .snapshots()
        .listen((doc) {
          if (doc.exists && mounted) {
            final data = doc.data() ?? {};
            final List<dynamic> paired =
                data[_AppFirestore.fieldPairedDevices] as List<dynamic>? ?? [];
            setState(() {
              _userPairedDevices = paired.map((e) => e.toString()).toList();
            });
            _listenToDeviceNames();
            _listenToAggregatedTotals();
          }
        });
  }

  /// Listens to devices/{panelId} so user-renamed panel names persist across telemetry pushes
  void _listenToDeviceNames() {
    final Set<String> panelIds = {
      ..._userDetectedPanels,
      ..._userPairedDevices,
      ..._telemetryPanelIds,
    }.where((id) => id.trim().isNotEmpty).toSet();

    final sortedIds = panelIds.toList()..sort();
    final signature = sortedIds.join(',');
    if (signature == _lastDeviceNamesSignature) return;
    _lastDeviceNamesSignature = signature;

    for (final sub in _deviceNameSubscriptions) {
      sub.cancel();
    }
    _deviceNameSubscriptions.clear();

    for (final panelId in sortedIds) {
      final sub = FirebaseFirestore.instance
          .collection('devices')
          .doc(panelId)
          .snapshots(includeMetadataChanges: false)
          .listen((doc) {
            if (!mounted) return;
            final customName =
                doc.data()?['panel_name']?.toString().trim() ?? '';
            setState(() {
              if (customName.isNotEmpty) {
                _devicePanelNames[panelId] = customName;
              } else {
                _devicePanelNames.remove(panelId);
              }
            });
          });
      _deviceNameSubscriptions.add(sub);
    }
  }

  bool _isAutoGeneratedPanelName(
    String candidate,
    String panelId,
    String groupName,
  ) {
    final lower = candidate.trim().toLowerCase();
    if (lower.isEmpty) return true;
    final idLower = panelId.trim().toLowerCase();
    final groupLower = groupName.trim().toLowerCase();
    return lower == idLower ||
        lower == 'solar panel $idLower' ||
        lower == '$idLower - $groupLower' ||
        lower == _AppStrings.unnamedPanel.toLowerCase();
  }

  String _resolveDisplayPanelName({
    required String panelId,
    required SystemJsonMap panelData,
    required int panelIndex,
    required String groupName,
  }) {
    final defaultSequenceName = 'Panel_$panelIndex - $groupName';

    final localName = _localRenamedPanels[panelId]?.trim();
    if (localName != null && localName.isNotEmpty) {
      return localName;
    }

    final deviceName = _devicePanelNames[panelId]?.trim();
    if (deviceName != null &&
        !_isAutoGeneratedPanelName(deviceName, panelId, groupName)) {
      return deviceName;
    }

    final siteSavedName = _sitePanelNames[panelId]?.trim();
    if (siteSavedName != null &&
        !_isAutoGeneratedPanelName(siteSavedName, panelId, groupName)) {
      return siteSavedName;
    }

    final telemetryName = (panelData['panel_name'] ?? panelData['name'] ?? '')
        .toString()
        .trim();
    if (telemetryName.isNotEmpty &&
        !_isAutoGeneratedPanelName(telemetryName, panelId, groupName)) {
      return telemetryName;
    }

    return defaultSequenceName;
  }

  List<String> _resolveAnalyticsTargets() {
    if (_connectedSitesMap.isEmpty) {
      return [];
    }
    final user = FirebaseAuth.instance.currentUser;
    final Set<String> targets = {
      ..._connectedSitesMap.keys,
      ..._userDetectedPanels,
      ..._telemetryPanelIds,
    };
    if (user != null && user.uid.isNotEmpty) {
      targets.add('${_AppFirestore.userDocPrefix}${user.uid}');
    }
    return targets.where((t) => t.trim().isNotEmpty).toList()..sort();
  }

  String _computeWeekDocId(DateTime now) {
    final daysSinceSun = (now.weekday % 7);
    final sunDate = now.subtract(Duration(days: daysSinceSun));
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays + 1;
    final wNum = ((dayOfYear - now.weekday + 10) / 7)
        .floor()
        .toString()
        .padLeft(2, '0');
    return '${sunDate.year}-W$wNum';
  }

  /// Listens to pre-aggregated Firestore analytics collection across user panels & sites
  void _listenToAggregatedTotals({bool forceResubscribe = false}) {
    final targets = _resolveAnalyticsTargets();
    final signature = '$selectedTimeRange|${targets.join(",")}';
    if (!forceResubscribe && signature == _lastAnalyticsSignature) {
      return;
    }
    _lastAnalyticsSignature = signature;

    for (final sub in _analyticsSubscriptions) {
      sub.cancel();
    }
    _analyticsSubscriptions.clear();

    if (targets.isEmpty) {
      if (mounted) {
        setState(() {
          _aggregatedTotalKwh = 0.0;
          _aggregatedPeakOutputKw = 0.0;
          _panelTimeRangeKwh = {};
        });
      }
      return;
    }

    final DateTime now = DateTime.now();
    final String dateStr =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    final String weekStr = _computeWeekDocId(now);
    final String yearStr = "${now.year}";

    final String subCol;
    final String docKey;
    if (selectedTimeRange == _AppStrings.timeRangeToday) {
      subCol = _AppFirestore.collectionDaily;
      docKey = dateStr;
    } else if (selectedTimeRange == _AppStrings.timeRangeThisWeek) {
      subCol = _AppFirestore.collectionWeekly;
      docKey = weekStr;
    } else {
      subCol = _AppFirestore.collectionAnnually;
      docKey = yearStr;
    }

    final Map<String, double> totalByTarget = {};
    final Map<String, Map<String, double>> barsByTarget = {};

    void recomputeTotals() {
      if (!mounted) return;
      double totalSum = 0.0;
      final Map<String, double> mergedBars = {};

      totalByTarget.forEach((target, kwh) {
        totalSum += max(0.0, kwh);
      });

      barsByTarget.forEach((_, bars) {
        bars.forEach((bucket, val) {
          mergedBars[bucket] = max(0.0, (mergedBars[bucket] ?? 0.0) + val);
        });
      });

      double peak = 0.0;
      for (final v in mergedBars.values) {
        if (v > peak) peak = v;
      }

      setState(() {
        _aggregatedTotalKwh = max(0.0, totalSum);
        _aggregatedPeakOutputKw = max(0.0, peak);
        _panelTimeRangeKwh = Map<String, double>.from(totalByTarget);
      });
    }

    const monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final currentMonthLabel = monthNames[now.month - 1];

    for (final targetDoc in targets) {
      final sub = FirebaseFirestore.instance
          .collection(_AppFirestore.collectionAnalytics)
          .doc(targetDoc)
          .collection(subCol)
          .doc(docKey)
          .snapshots(includeMetadataChanges: false)
          .listen((doc) {
            if (!mounted) return;
            if (!doc.exists || doc.data() == null) {
              totalByTarget.remove(targetDoc);
              barsByTarget.remove(targetDoc);
              recomputeTotals();
              return;
            }

            final data = doc.data()!;
            final barsRaw = _asMap(data[_AppFirestore.fieldBars]);

            final Map<String, double> parsedBars = {};
            barsRaw.forEach((k, rawVal) {
              double v = 0.0;
              if (rawVal is Map) {
                v =
                    (rawVal[_AppFirestore.fieldRawKwh] as num?)?.toDouble() ??
                    (rawVal[_AppFirestore.fieldVal] as num?)?.toDouble() ??
                    0.0;
              } else if (rawVal is num) {
                v = rawVal.toDouble();
              }
              parsedBars[k] = max(0.0, v);
            });

            if (selectedTimeRange == _AppStrings.timeRangeThisMonth) {
              final double mKwh = parsedBars[currentMonthLabel] ?? 0.0;
              totalByTarget[targetDoc] = mKwh;
              barsByTarget[targetDoc] = mKwh > 0
                  ? {currentMonthLabel: mKwh}
                  : {};
            } else {
              double docTotal =
                  (data[_AppFirestore.fieldTotalKwh] as num?)?.toDouble() ??
                  (data['total_kwh'] as num?)?.toDouble() ??
                  0.0;
              if (docTotal <= 0.0 && parsedBars.isNotEmpty) {
                docTotal = parsedBars.values.fold(0.0, (s, v) => s + v);
              }
              totalByTarget[targetDoc] = max(0.0, docTotal);
              barsByTarget[targetDoc] = parsedBars;
            }

            recomputeTotals();
          });

      _analyticsSubscriptions.add(sub);
    }
  }

  Future<void> _handleLogout() async {
    if ((_scaffoldKey.currentState?.isDrawerOpen ?? false) &&
        Navigator.canPop(context)) {
      Navigator.pop(context);
    }

    await FirebaseAuth.instance.signOut();

    if (!mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const SlickLoginScreen()),
      (route) => false,
    );
  }

  void _showRenamePanelDialog(String panelId, String currentName) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_AppDimensions.radiusCard),
          ),
          title: const Text(
            'Rename Panel',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Enter new panel name',
              filled: true,
              fillColor: _AppColors.drawerBgGrey,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: _AppDimensions.spacingMedium,
                vertical: _AppDimensions.spacingSmall,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(_AppDimensions.radiusCard),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: _AppColors.textSubtleGrey),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _AppColors.midGreen,
                foregroundColor: _AppColors.backgroundWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    _AppDimensions.radiusCard,
                  ),
                ),
              ),
              onPressed: () async {
                final newName = controller.text.trim();
                if (newName.isNotEmpty) {
                  Navigator.pop(dialogContext);
                  if (mounted) {
                    setState(() {
                      _localRenamedPanels[panelId] = newName;
                      _devicePanelNames[panelId] = newName;
                      _sitePanelNames[panelId] = newName;
                    });
                  }

                  final currentUid = FirebaseAuth.instance.currentUser?.uid;
                  final String? aggId =
                      _panelToAggregatorMap[panelId] ??
                      (_connectedSitesMap.length == 1
                          ? _connectedSitesMap.keys.first
                          : null);

                  bool savedAny = false;
                  Object? lastError;

                  try {
                    await FirebaseFirestore.instance
                        .collection('devices')
                        .doc(panelId)
                        .set({
                          'panel_name': newName,
                          if (currentUid != null) 'owner_uid': currentUid,
                        }, SetOptions(merge: true));
                    savedAny = true;
                  } catch (e) {
                    lastError = e;
                  }

                  if (aggId != null && aggId.isNotEmpty) {
                    try {
                      await FirebaseFirestore.instance
                          .collection('aggregators')
                          .doc(aggId)
                          .set({
                            'panel_names': {panelId: newName},
                          }, SetOptions(merge: true));
                      savedAny = true;
                    } catch (e) {
                      lastError = e;
                    }
                  }

                  try {
                    await FirebaseFirestore.instance
                        .collection(_AppFirestore.collectionSystemStatus)
                        .doc(_AppFirestore.docCurrent)
                        .set({
                          'panels': {
                            panelId: {'panel_name': newName},
                          },
                        }, SetOptions(merge: true));
                    savedAny = true;
                  } catch (e) {
                    lastError = e;
                  }

                  if (!savedAny && mounted && lastError != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Error renaming panel: $lastError'),
                      ),
                    );
                  }
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  SystemJsonMap _asMap(dynamic raw) {
    if (raw is Map<String, dynamic>) return raw;
    if (raw is Map) {
      return raw.map((key, value) => MapEntry(key.toString(), value));
    }
    return <String, dynamic>{};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildSideMenu(context),
      appBar: _buildAppBar(),
      body: Container(
        color: _AppColors.backgroundWhite,
        child: StreamBuilder<SystemDocumentSnapshot>(
          stream: _telemetryStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting &&
                !snapshot.hasData) {
              return const Center(child: CircularProgressIndicator.adaptive());
            }

            final SystemJsonMap telemetryData =
                (snapshot.hasData && snapshot.data!.data() != null)
                ? _asMap(snapshot.data!.data())
                : <String, dynamic>{};

            final SystemJsonMap batteryMap = _asMap(
              telemetryData[_AppFirestore.fieldBattery],
            );
            final double soc =
                ((batteryMap[_AppFirestore.fieldBatterySoc] ??
                            batteryMap[_AppFirestore.fieldSoc] ??
                            telemetryData[_AppFirestore.fieldBatterySoc] ??
                            telemetryData[_AppFirestore.fieldSoc] ??
                            widget.currentPercentage)
                        as num)
                    .toDouble();

            final double tariffRate =
                ((telemetryData['tariff_rate_per_kwh'] as num?)?.toDouble() ??
                        12.0)
                    .clamp(0.0, double.infinity);

            // Strictly clamp live metrics to positive values only (no usage / negative values on dashboard)
            final bool hasClaimedSites = _connectedSitesMap.isNotEmpty;

            final double liveTotalToday = hasClaimedSites
                ? ((telemetryData[_AppFirestore.fieldTotalKwhToday] ??
                            telemetryData[_AppFirestore
                                .fieldTotalGeneratedKwh] ??
                            0.0)
                        .toDouble())
                    .clamp(0.0, double.infinity)
                : 0.0;

            final double displayTotalGenerated = hasClaimedSites
                ? (_aggregatedTotalKwh > 0.0
                        ? _aggregatedTotalKwh
                        : liveTotalToday)
                    .clamp(0.0, double.infinity)
                : 0.0;

            final double telemetryPeakOutput = hasClaimedSites
                ? ((telemetryData[_AppFirestore.fieldPeakOutputKw] ??
                            telemetryData[_AppFirestore.fieldPeakPower] ??
                            0.0)
                        .toDouble())
                    .clamp(0.0, double.infinity)
                : 0.0;

            final double peakOutput = hasClaimedSites
                ? (_aggregatedPeakOutputKw > 0.0
                        ? _aggregatedPeakOutputKw
                        : telemetryPeakOutput)
                    .clamp(0.0, double.infinity)
                : 0.0;

            final double telemetrySavings = hasClaimedSites
                ? ((telemetryData[_AppFirestore.fieldEstimatedSavingsPhp] ??
                            telemetryData[_AppFirestore
                                .fieldEstimatedSavings] ??
                            telemetryData[_AppFirestore.fieldSavingsPhp] ??
                            0.0)
                        .toDouble())
                    .clamp(0.0, double.infinity)
                : 0.0;

            final double estimatedSavings = hasClaimedSites
                ? (_aggregatedTotalKwh > 0.0
                        ? (_aggregatedTotalKwh * tariffRate)
                        : (telemetrySavings > 0.0
                              ? telemetrySavings
                              : displayTotalGenerated * tariffRate))
                    .clamp(0.0, double.infinity)
                : 0.0;

            final SystemJsonMap rawGroupsMap = _asMap(
              telemetryData[_AppFirestore.fieldGroups],
            );

            final SystemJsonMap rawPanelsMap = _asMap(
              telemetryData[_AppFirestore.fieldPanels],
            );

            final String? currentUid = FirebaseAuth.instance.currentUser?.uid;
            final SystemJsonMap userPanelsMap = {};

            // Process telemetry panels from system_status/current (only for actively claimed aggregators)
            if (_connectedSitesMap.isNotEmpty) {
              rawPanelsMap.forEach((pId, pDataRaw) {
                if (pDataRaw is Map) {
                  final SystemJsonMap pData = _asMap(pDataRaw);
                  final String? aggregatorId =
                      pData['aggregator_id']?.toString() ??
                      _panelToAggregatorMap[pId];

                  final bool isClaimedByConnectedSite =
                      aggregatorId != null &&
                      _connectedSitesMap.keys.any(
                        (k) => k.toLowerCase() == aggregatorId.toLowerCase(),
                      );

                  final bool isDetectedInClaimedSite =
                      _userDetectedPanels.contains(pId) ||
                      _panelToAggregatorMap.containsKey(pId);

                  if (isClaimedByConnectedSite || isDetectedInClaimedSite) {
                    userPanelsMap[pId] = pData;
                  }
                }
              });
            }

            // Synthesize fallback panel entries for detected panels not yet in telemetryData
            for (final pId in _userDetectedPanels) {
              if (!userPanelsMap.containsKey(pId)) {
                final String aggId = _panelToAggregatorMap[pId] ?? '';
                userPanelsMap[pId] = {
                  'panel_id': pId,
                  'aggregator_id': aggId,
                  'owner_uid': currentUid,
                  'sensor_data': {'output_power_w': 0.0},
                  'power_kwh': 0.0,
                };
              }
            }

            final discoveredPanelIds = userPanelsMap.keys
                .map((k) => k.toString())
                .toSet();
            if (discoveredPanelIds.length != _telemetryPanelIds.length ||
                !_telemetryPanelIds.containsAll(discoveredPanelIds)) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted) return;
                _telemetryPanelIds = discoveredPanelIds;
                _listenToDeviceNames();
                _listenToAggregatedTotals();
              });
            }

            final SystemJsonMap userGroupsMap = {};

            _connectedSitesMap.forEach((siteId, siteName) {
              userGroupsMap[siteId] = {
                _AppFirestore.fieldGroupName: siteName,
                _AppFirestore.fieldName: siteName,
                _AppFirestore.fieldOwnerUid: currentUid,
              };
            });

            rawGroupsMap.forEach((gId, gDataRaw) {
              if (gDataRaw is Map) {
                final SystemJsonMap gData = _asMap(gDataRaw);
                final String? groupOwner =
                    gData[_AppFirestore.fieldOwnerUid] ??
                    gData[_AppFirestore.fieldOwnerUidCamel];
                final String groupName =
                    (_connectedSitesMap[gId] ??
                            gData[_AppFirestore.fieldGroupName] ??
                            gData[_AppFirestore.fieldName] ??
                            '')
                        .toString();

                final bool hasMemberPanel = userPanelsMap.values.any((p) {
                  final pGroup = p[_AppFirestore.fieldGroup]?.toString();
                  return pGroup == gId || pGroup == groupName;
                });

                if (groupOwner == currentUid ||
                    _connectedSitesMap.containsKey(gId) ||
                    hasMemberPanel) {
                  userGroupsMap[gId] = {
                    ...gData,
                    _AppFirestore.fieldGroupName: groupName,
                  };
                }
              }
            });

            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                topDashboard(soc: soc, totalGenerated: displayTotalGenerated),
                const SizedBox(height: _AppDimensions.spacingSmall),
                _buildLiveMetricsRow(peakOutput, estimatedSavings),
                _buildMonitoringHeader(userGroupsMap),
                _buildPanelsList(userPanelsMap, userGroupsMap, telemetryData),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildLiveMetricsRow(double peakOutput, double estimatedSavings) {
    final double cardWidth =
        MediaQuery.of(context).size.width *
        _AppDimensions.cardWidthFactorMetric;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Container(
          height: _AppDimensions.metricCardHeight,
          width: cardWidth,
          decoration: _cardBoxDecoration(),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(
                  top: _AppDimensions.spacingSmall,
                  bottom: _AppDimensions.spacingSmall,
                ),
                child: Text(
                  _AppStrings.peakOutputLabel,
                  style: TextStyle(
                    fontSize: _AppDimensions.fontCardTitle,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: _AppDimensions.spacingSmall,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.0, 0.1),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: Text(
                        peakOutput.toStringAsFixed(1),
                        key: ValueKey<double>(peakOutput),
                        style: const TextStyle(
                          fontSize: _AppDimensions.fontExtraLarge,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: _AppDimensions.spacingMicro),
                    const Padding(
                      padding: EdgeInsets.only(
                        bottom: _AppDimensions.spacingSmall,
                      ),
                      child: Text(_AppStrings.unitKwhLower),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          height: _AppDimensions.metricCardHeight,
          width: cardWidth,
          decoration: _cardBoxDecoration(),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(
                  top: _AppDimensions.spacingSmall,
                  bottom: _AppDimensions.spacingSmall,
                ),
                child: Text(
                  _AppStrings.estimatedSavingsLabel,
                  style: TextStyle(
                    fontSize: _AppDimensions.fontCardTitle,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: _AppDimensions.spacingSmall,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                        bottom: _AppDimensions.spacingSmall,
                      ),
                      child: Text(_AppStrings.currencySymbol),
                    ),
                    const SizedBox(width: 3),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.0, 0.1),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: Text(
                        estimatedSavings.toStringAsFixed(0),
                        key: ValueKey<double>(estimatedSavings),
                        style: const TextStyle(
                          fontSize: _AppDimensions.fontExtraLarge,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMonitoringHeader(SystemJsonMap groupsMap) {
    List<String> dynamicFilters = [_AppStrings.filterViewAll];

    if (groupsMap.isNotEmpty) {
      List<SystemJsonMap> groupList = groupsMap.values
          .map((e) => SystemJsonMap.from(e as Map))
          .toList();

      groupList.sort((a, b) {
        final int orderA =
            ((a[_AppFirestore.fieldGroupOrder] ?? a[_AppFirestore.fieldOrder])
                    as num?)
                ?.toInt() ??
            0;
        final int orderB =
            ((b[_AppFirestore.fieldGroupOrder] ?? b[_AppFirestore.fieldOrder])
                    as num?)
                ?.toInt() ??
            0;
        return orderA.compareTo(orderB);
      });

      for (var g in groupList) {
        final groupName =
            g[_AppFirestore.fieldGroupName] ?? g[_AppFirestore.fieldName];
        if (groupName != null && groupName.toString().isNotEmpty) {
          dynamicFilters.add(groupName.toString());
        }
      }
    }

    final String activeFilter = dynamicFilters.contains(selectedFilter)
        ? selectedFilter
        : _AppStrings.filterViewAll;

    return Padding(
      padding: const EdgeInsets.only(
        left: 17,
        right: 15,
        top: _AppDimensions.spacingSmall + 2,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            _AppStrings.monitoringTitle,
            style: TextStyle(
              fontSize: _AppDimensions.fontSectionTitle,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          const Text(
            _AppStrings.sortByLabel,
            style: TextStyle(
              fontSize: _AppDimensions.fontBodySmall,
              color: _AppColors.textGrey,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5.0),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: activeFilter,
                dropdownColor: _AppColors.backgroundWhite,
                isDense: true,
                isExpanded: false,
                alignment: Alignment.center,
                icon: const Padding(
                  padding: EdgeInsets.only(left: 6),
                  child: Icon(
                    CupertinoIcons.chevron_down,
                    size: _AppDimensions.iconSizeExtraSmall,
                    color: _AppColors.textBlack,
                  ),
                ),
                style: const TextStyle(
                  color: _AppColors.textBlack,
                  fontSize: _AppDimensions.fontBodyMedium,
                  fontWeight: FontWeight.bold,
                ),
                borderRadius: BorderRadius.circular(
                  _AppDimensions.radiusDropdownFilter,
                ),
                onChanged: (String? newValue) {
                  if (newValue != null && newValue != selectedFilter) {
                    setState(() {
                      selectedFilter = newValue;
                    });
                  }
                },
                items: dynamicFilters.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    alignment: Alignment.center,
                    child: Text(value, textAlign: TextAlign.center),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPanelsList(
    SystemJsonMap panelsMap,
    SystemJsonMap groupsMap,
    SystemJsonMap telemetryData,
  ) {
    if (panelsMap.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(
          vertical: _AppDimensions.spacingExtraLarge,
        ),
        child: Center(
          child: Text(
            _AppStrings.noPanelsRegistered,
            style: TextStyle(
              color: _AppColors.textGrey,
              fontSize: _AppDimensions.fontBodyMedium,
            ),
          ),
        ),
      );
    }

    if (groupsMap.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(
          vertical: _AppDimensions.spacingExtraLarge,
        ),
        child: Center(
          child: Text(
            _AppStrings.noGroupsAvailable,
            style: TextStyle(
              color: _AppColors.textGrey,
              fontSize: _AppDimensions.fontBodyMedium,
            ),
          ),
        ),
      );
    }

    List<SystemJsonMap> allPanelsList = panelsMap.entries.map((entry) {
      final map = SystemJsonMap.from(entry.value as Map);
      map['panel_id'] ??= entry.key;
      return map;
    }).toList();

    allPanelsList.sort((a, b) {
      final int orderA =
          ((a[_AppFirestore.fieldPanelOrder] ?? a[_AppFirestore.fieldOrder])
                  as num?)
              ?.toInt() ??
          0;
      final int orderB =
          ((b[_AppFirestore.fieldPanelOrder] ?? b[_AppFirestore.fieldOrder])
                  as num?)
              ?.toInt() ??
          0;
      final int cmp = orderA.compareTo(orderB);
      if (cmp != 0) return cmp;
      return (a['panel_id'] ?? '').toString().compareTo(
        (b['panel_id'] ?? '').toString(),
      );
    });

    List<MapEntry<String, SystemJsonMap>> groupEntries = groupsMap.entries
        .map((e) => MapEntry(e.key, _asMap(e.value)))
        .toList();

    groupEntries.sort((a, b) {
      final int orderA =
          ((a.value[_AppFirestore.fieldGroupOrder] ??
                      a.value[_AppFirestore.fieldOrder])
                  as num?)
              ?.toInt() ??
          0;
      final int orderB =
          ((b.value[_AppFirestore.fieldGroupOrder] ??
                      b.value[_AppFirestore.fieldOrder])
                  as num?)
              ?.toInt() ??
          0;
      return orderA.compareTo(orderB);
    });

    if (selectedFilter != _AppStrings.filterViewAll) {
      groupEntries = groupEntries.where((entry) {
        final String groupName =
            (_connectedSitesMap[entry.key] ??
                    entry.value[_AppFirestore.fieldGroupName] ??
                    entry.value[_AppFirestore.fieldName] ??
                    '')
                .toString();
        return entry.key == selectedFilter || groupName == selectedFilter;
      }).toList();
    }

    if (groupEntries.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(
          vertical: _AppDimensions.spacingExtraLarge,
        ),
        child: Center(
          child: Text(
            _AppStrings.noPanelsFoundInGroup,
            style: TextStyle(
              color: _AppColors.textGrey,
              fontSize: _AppDimensions.fontBodyMedium,
            ),
          ),
        ),
      );
    }

    // Evaluate preloaded status from system telemetry timestamps
    final lastUpdatedVal = telemetryData['last_updated'];
    DateTime? lastUpdatedTime;
    bool isOpiOffline = true;
    if (lastUpdatedVal != null) {
      if (lastUpdatedVal is Timestamp) {
        lastUpdatedTime = lastUpdatedVal.toDate().toUtc();
      } else if (lastUpdatedVal is String && lastUpdatedVal.isNotEmpty) {
        lastUpdatedTime = DateTime.tryParse(lastUpdatedVal)?.toUtc();
      } else if (lastUpdatedVal is int) {
        lastUpdatedTime = DateTime.fromMillisecondsSinceEpoch(
          lastUpdatedVal,
          isUtc: true,
        );
      }
      if (lastUpdatedTime != null) {
        final diffSec = DateTime.now()
            .toUtc()
            .difference(lastUpdatedTime)
            .inSeconds;
        isOpiOffline = diffSec > 75;
      }
    }

    List<Widget> children = [];

    for (var groupEntry in groupEntries) {
      final String groupKey = groupEntry.key;
      final SystemJsonMap groupData = groupEntry.value;
      final String groupName =
          _connectedSitesMap[groupKey] ??
          groupData[_AppFirestore.fieldGroupName] ??
          groupData[_AppFirestore.fieldName] ??
          _AppStrings.unnamedGroup;

      final groupPanels = allPanelsList.where((panelData) {
        return _isPanelInGroup(panelData, groupKey, groupData);
      }).toList();

      children.add(
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AnalyticsScreen(
                  initialSiteId: groupKey,
                  initialSiteName: groupName,
                ),
              ),
            );
          },
          child: _buildGroupSectionHeader(groupName),
        ),
      );

      if (groupPanels.isEmpty) {
        children.add(
          const Padding(
            padding: EdgeInsets.only(
              bottom: _AppDimensions.spacingMedium,
              top: _AppDimensions.spacingMicro,
            ),
            child: Center(
              child: Text(
                _AppStrings.noPanelsInThisGroup,
                style: TextStyle(
                  color: _AppColors.textGrey,
                  fontSize: _AppDimensions.fontSubtitle,
                ),
              ),
            ),
          ),
        );
      } else {
        for (int i = 0; i < groupPanels.length; i++) {
          final panelData = groupPanels[i];
          final int panelIndex = i + 1;
          final String panelId =
              panelData['panel_id']?.toString() ??
              panelData['id']?.toString() ??
              'panel_$panelIndex';

          final String displayPanelName = _resolveDisplayPanelName(
            panelId: panelId,
            panelData: panelData,
            panelIndex: panelIndex,
            groupName: groupName,
          );

          final SystemJsonMap sensorData = _asMap(
            panelData[_AppFirestore.fieldSensorData],
          );

          final double rawPowerW =
              ((sensorData[_AppFirestore.fieldOutputPowerW] ?? 0.0) as num)
                  .toDouble();

          // Enforce positive actual gain value (no usage or negative numbers shown on individual panel cards)
          final double rawVal =
              sensorData[_AppFirestore.fieldOutputPowerW] != null
              ? rawPowerW / 1000.0
              : ((panelData[_AppFirestore.fieldPowerKwh] ??
                            panelData[_AppFirestore.fieldPowerW] ??
                            panelData[_AppFirestore.fieldPower] ??
                            0.0)
                        as num)
                    .toDouble();

          final double syncedPanelKwh = _panelTimeRangeKwh[panelId] ?? 0.0;
          final double value = (syncedPanelKwh > 0.0 ? syncedPanelKwh : rawVal)
              .clamp(0.0, double.infinity);

          final bool panelRemoved = panelData['panel_removed'] == true;
          final String preloadedStatus = isOpiOffline
              ? MonitoringScreen.statusOffline
              : (panelRemoved
                    ? MonitoringScreen.statusPanelRemoved
                    : MonitoringScreen.statusActive);

          children.add(
            _SwipeablePanelCard(
              key: ValueKey<String>('swipe_panel_$panelId'),
              panelId: panelId,
              title: displayPanelName,
              value: value,
              preloadedStatus: preloadedStatus,
              lastUpdatedTime: lastUpdatedTime,
              onRename: () => _showRenamePanelDialog(panelId, displayPanelName),
            ),
          );
        }
      }
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      child: Column(
        key: ValueKey<String>('panels_list_$selectedFilter'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  bool _isPanelInGroup(
    SystemJsonMap panelData,
    String groupKey,
    SystemJsonMap groupData,
  ) {
    final String groupName =
        (_connectedSitesMap[groupKey] ??
                groupData[_AppFirestore.fieldGroupName] ??
                groupData[_AppFirestore.fieldName] ??
                '')
            .toString();

    final String panelId =
        panelData['panel_id']?.toString() ?? panelData['id']?.toString() ?? '';
    final String? panelGroup = panelData[_AppFirestore.fieldGroup]?.toString();
    final String? panelGroupName = panelData[_AppFirestore.fieldGroupName]
        ?.toString();
    final String? panelAggregatorId =
        panelData['aggregator_id']?.toString() ??
        _panelToAggregatorMap[panelId];

    if (panelAggregatorId != null &&
        panelAggregatorId.toLowerCase() == groupKey.toLowerCase()) {
      return true;
    }

    if (panelGroup != null &&
        panelGroup.isNotEmpty &&
        panelGroup.toLowerCase() == groupKey.toLowerCase()) {
      return true;
    }

    if (groupName.isNotEmpty) {
      if (panelGroup?.toLowerCase() == groupName.toLowerCase()) return true;
      if (panelGroupName?.toLowerCase() == groupName.toLowerCase()) return true;
    }

    if (_connectedSitesMap.length == 1 &&
        _connectedSitesMap.containsKey(groupKey)) {
      return true;
    }

    return false;
  }

  Widget _buildGroupSectionHeader(String groupName) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 17,
        right: 17,
        top: 14,
        bottom: _AppDimensions.spacingTiny,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(_AppDimensions.spacingMicro),
            decoration: BoxDecoration(
              color: _AppColors.midGreen.withValues(
                alpha: _AppDimensions.shadowAlphaIconBg,
              ),
              borderRadius: BorderRadius.circular(_AppDimensions.radiusBadge),
            ),
            child: const Icon(
              CupertinoIcons.rectangle_grid_2x2,
              size: _AppDimensions.iconSizeSmall,
              color: _AppColors.midGreen,
            ),
          ),
          const SizedBox(width: _AppDimensions.spacingTiny),
          Text(
            groupName,
            style: const TextStyle(
              fontSize: _AppDimensions.fontCardTitle,
              fontWeight: FontWeight.bold,
              color: _AppColors.textBlack87,
            ),
          ),
          const Spacer(),
          const Icon(
            CupertinoIcons.chevron_right,
            size: _AppDimensions.iconSizeSmall,
            color: _AppColors.textGrey,
          ),
        ],
      ),
    );
  }

  Widget topDashboard({required double soc, required double totalGenerated}) {
    return Container(
      height: _AppDimensions.dashboardHeight,
      decoration: const BoxDecoration(
        color: _AppColors.midGreen,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(_AppDimensions.radiusDashboard),
          bottomRight: Radius.circular(_AppDimensions.radiusDashboard),
        ),
        gradient: LinearGradient(
          colors: [_AppColors.darkGreen, _AppColors.midGreen],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.38, 1],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 65,
            bottom: 0,
            right: 0,
            child: Image.asset(
              _AppStrings.houseDashAsset,
              fit: BoxFit.contain,
              alignment: Alignment.topRight,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: _AppDimensions.spacingSmall,
              left: _AppDimensions.spacingStandard,
              right: _AppDimensions.spacingStandard,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildDashboardStatusIcon(),
                    const Spacer(),
                    _buildTimeRangeDropdown(),
                  ],
                ),
                const SizedBox(height: _AppDimensions.spacingStandard),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0.0, 0.15),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: Text(
                            totalGenerated.toStringAsFixed(2),
                            key: ValueKey<String>(
                              'total_gen_${selectedTimeRange}_$totalGenerated',
                            ),
                            style: const TextStyle(
                              fontSize: _AppDimensions.fontHeaderLarge,
                              fontWeight: FontWeight.bold,
                              color: _AppColors.iconWhite,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          _AppStrings.unitKwhUpper,
                          style: TextStyle(
                            fontSize: _AppDimensions.fontHeaderMedium,
                            fontWeight: FontWeight.bold,
                            color: _AppColors.iconWhite,
                          ),
                        ),
                      ],
                    ),
                    const Text(
                      _AppStrings.totalGeneratedLabel,
                      style: TextStyle(
                        fontSize: _AppDimensions.fontSectionHeader,
                        color: _AppColors.iconWhite,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeRangeDropdown() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: _AppColors.darkGreen,
        borderRadius: BorderRadius.circular(_AppDimensions.radiusDropdown),
        border: Border.all(
          color: _AppColors.borderGreen,
          width: _AppDimensions.borderWidthStandard,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedTimeRange,
          dropdownColor: _AppColors.darkGreen,
          icon: const Padding(
            padding: EdgeInsets.only(left: _AppDimensions.spacingMicro),
            child: Icon(
              CupertinoIcons.chevron_down,
              size: _AppDimensions.iconSizeSmall,
              color: _AppColors.iconWhite,
            ),
          ),
          style: const TextStyle(
            color: _AppColors.iconWhite,
            fontSize: _AppDimensions.fontBodySmall,
            fontWeight: FontWeight.w500,
          ),
          borderRadius: BorderRadius.circular(
            _AppDimensions.radiusDropdownMenu,
          ),
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                selectedTimeRange = newValue;
              });
              _listenToAggregatedTotals();
            }
          },
          items: timeRanges.map((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildDashboardStatusIcon() {
    return Row(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          child: Stack(
            alignment: Alignment.center,
            children: const [
              Icon(
                CupertinoIcons.bolt_fill,
                size: _AppDimensions.iconSizeExtraLarge,
                color: _AppColors.iconWhite,
              ),
              Icon(
                CupertinoIcons.bolt_fill,
                size: _AppDimensions.iconSizeLarge,
                color: _AppColors.textBlack,
              ),
              Icon(
                CupertinoIcons.bolt_fill,
                size: _AppDimensions.iconSizeMediumLarge,
                color: _AppColors.boltYellow,
              ),
            ],
          ),
        ),
        _buildBadgeIcon(CupertinoIcons.exclamationmark_triangle),
        _buildBadgeIcon(CupertinoIcons.battery_100),
      ],
    );
  }

  Widget _buildBadgeIcon(IconData icon) {
    return Container(
      height: _AppDimensions.appBarButtonSize,
      width: _AppDimensions.appBarButtonSize,
      margin: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: _AppColors.borderGreen,
          width: _AppDimensions.borderWidthThick,
        ),
        boxShadow: [
          BoxShadow(
            color: _AppColors.textBlack.withValues(
              alpha: _AppDimensions.shadowAlphaBadge,
            ),
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(
        icon,
        size: _AppDimensions.iconSizeMediumLarge,
        color: _AppColors.iconWhite,
      ),
    );
  }

  Widget _buildSideMenu(BuildContext context) {
    return Drawer(
      backgroundColor: _AppColors.backgroundWhite,
      elevation: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(
              top: 60,
              left: _AppDimensions.spacingLarge,
              right: _AppDimensions.spacingLarge,
              bottom: 20,
            ),
            color: _AppColors.backgroundWhite,
            child: Row(
              children: [
                Container(
                  height: _AppDimensions.drawerHeaderIconSize,
                  width: _AppDimensions.drawerHeaderIconSize,
                  decoration: BoxDecoration(
                    color: _AppColors.drawerBgGrey,
                    borderRadius: BorderRadius.circular(
                      _AppDimensions.radiusDropdownFilter,
                    ),
                    border: Border.all(color: _AppColors.drawerBorderGrey),
                  ),
                  child: const Icon(
                    CupertinoIcons.bolt,
                    color: _AppColors.textBlack87,
                    size: _AppDimensions.iconSizeStandard,
                  ),
                ),
                const SizedBox(width: 14),
                const Text(
                  _AppStrings.menuHeader,
                  style: TextStyle(
                    color: _AppColors.textBlack,
                    fontSize: _AppDimensions.fontDrawerMenu,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: _AppDimensions.spacingLarge,
            ),
            child: Divider(color: _AppColors.drawerBorderGrey, height: 1),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: _AppDimensions.spacingMedium,
                vertical: _AppDimensions.spacingMedium,
              ),
              children: [
                _buildSectionHeader(_AppStrings.sectionDashboards),
                _buildDrawerItem(
                  icon: CupertinoIcons.chart_pie,
                  title: _AppStrings.menuOverview,
                  isSelected: true,
                  onTap: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                ),
                _buildDrawerItem(
                  icon: CupertinoIcons.graph_square,
                  title: _AppStrings.menuMetrics,
                  onTap: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AnalyticsScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                _buildSectionHeader(_AppStrings.sectionSetup),
                _buildDrawerItem(
                  icon: CupertinoIcons.plus_square,
                  title: _AppStrings.menuAddSetup,
                  onTap: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const InitialSetupScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                _buildSectionHeader(_AppStrings.sectionSettingsAccount),
                _buildDrawerItem(
                  icon: CupertinoIcons.gear,
                  title: _AppStrings.menuSettings,
                  onTap: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsScreen(),
                      ),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: CupertinoIcons.square_arrow_right,
                  title: _AppStrings.menuLogOut,
                  isDestructive: true,
                  onTap: _handleLogout,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(_AppDimensions.spacingLarge),
            child: Text(
              _AppStrings.appVersion,
              style: TextStyle(
                color: _AppColors.textGrey500,
                fontSize: _AppDimensions.fontBodySmall,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 12,
        bottom: _AppDimensions.spacingTiny,
        top: _AppDimensions.spacingMicro,
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: _AppColors.textSubtleGrey,
          fontSize: _AppDimensions.fontSectionHeader,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    bool isSelected = false,
    bool isDestructive = false,
    required VoidCallback onTap,
  }) {
    final Color iconColor = isDestructive
        ? _AppColors.destructiveRed
        : (isSelected ? _AppColors.textPrimaryDark : _AppColors.textSubtleGrey);

    final Color textColor = isDestructive
        ? _AppColors.destructiveRed
        : (isSelected ? _AppColors.textBlack : _AppColors.textDarkGrey);

    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: ListTile(
        tileColor: isSelected ? _AppColors.drawerBgGrey : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_AppDimensions.radiusCard),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
        dense: true,
        leading: Icon(
          icon,
          color: iconColor,
          size: _AppDimensions.iconSizeDrawer,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: textColor,
            fontSize: _AppDimensions.fontBodyMedium,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        trailing: isSelected
            ? Container(
                width: _AppDimensions.radiusIndicatorDot,
                height: _AppDimensions.radiusIndicatorDot,
                decoration: const BoxDecoration(
                  color: _AppColors.activeIndicatorGreen,
                  shape: BoxShape.circle,
                ),
              )
            : null,
        onTap: onTap,
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    final currentUser = FirebaseAuth.instance.currentUser;
    final List<String> targetUids = ['all'];
    if (currentUser != null && currentUser.uid.isNotEmpty) {
      targetUids.add(currentUser.uid);
    }

    return AppBar(
      toolbarHeight: _AppDimensions.appBarHeight,
      leadingWidth: _AppDimensions.appBarHeight,
      backgroundColor: _AppColors.darkGreen,
      leading: Center(
        child: GestureDetector(
          onTap: () {
            _scaffoldKey.currentState?.openDrawer();
          },
          child: Container(
            height: _AppDimensions.appBarButtonSize,
            width: _AppDimensions.appBarButtonSize,
            decoration: BoxDecoration(
              color: Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(
                color: _AppColors.borderGreen,
                width: _AppDimensions.borderWidthStandard,
              ),
            ),
            alignment: Alignment.center,
            child: const Icon(
              CupertinoIcons.line_horizontal_3_decrease,
              size: _AppDimensions.iconSizeStandard,
              color: _AppColors.iconWhite,
            ),
          ),
        ),
      ),
      actions: [
        Center(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('notifications')
                .where('targetUid', whereIn: targetUids)
                .snapshots(),
            builder: (context, snapshot) {
              bool hasUnread = false;
              if (snapshot.hasData && snapshot.data != null) {
                for (var doc in snapshot.data!.docs) {
                  final data = doc.data() as Map<String, dynamic>? ?? {};
                  final isReadRaw = data['isRead'];
                  bool isRead = false;
                  if (isReadRaw is bool) {
                    isRead = isReadRaw;
                  } else if (isReadRaw is String) {
                    isRead = isReadRaw.toLowerCase() == 'true';
                  }
                  if (!isRead) {
                    hasUnread = true;
                    break;
                  }
                }
              }

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotificationScreen(),
                    ),
                  );
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: _AppDimensions.appBarButtonSize,
                      height: _AppDimensions.appBarButtonSize,
                      margin: const EdgeInsets.only(right: 15),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _AppColors.borderGreen,
                          width: _AppDimensions.borderWidthStandard,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        CupertinoIcons.bell,
                        size: _AppDimensions.iconSizeMedium,
                        color: _AppColors.iconWhite,
                      ),
                    ),
                    if (hasUnread)
                      Positioned(
                        top: 2,
                        right: 17,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: _AppColors.destructiveRed,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _AppColors.darkGreen,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  BoxDecoration _cardBoxDecoration() {
    return BoxDecoration(
      color: _AppColors.backgroundWhite,
      borderRadius: BorderRadius.circular(_AppDimensions.radiusCard),
      boxShadow: [
        BoxShadow(
          color: _AppColors.cardShadow.withValues(
            alpha: _AppDimensions.shadowAlphaCard,
          ),
          spreadRadius: 2,
          blurRadius: 3,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }
}

class _SwipeablePanelCard extends StatefulWidget {
  final String panelId;
  final String title;
  final double value;
  final String preloadedStatus;
  final DateTime? lastUpdatedTime;
  final VoidCallback onRename;

  const _SwipeablePanelCard({
    super.key,
    required this.panelId,
    required this.title,
    required this.value,
    required this.preloadedStatus,
    this.lastUpdatedTime,
    required this.onRename,
  });

  @override
  State<_SwipeablePanelCard> createState() => _SwipeablePanelCardState();
}

class _SwipeablePanelCardState extends State<_SwipeablePanelCard> {
  double _dragOffset = 0.0;
  static const double _actionsWidth = 85.0;

  void _close() {
    if (mounted) {
      setState(() {
        _dragOffset = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final double cardWidth =
        MediaQuery.of(context).size.width * _AppDimensions.cardWidthFactorPanel;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
      tween: Tween<double>(begin: 0.0, end: 1.0),
      builder: (context, animValue, child) {
        return Opacity(
          opacity: animValue,
          child: Transform.translate(
            offset: Offset(0, (1 - animValue) * 12),
            child: child,
          ),
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            height: _AppDimensions.panelMetricCardHeight,
            width: cardWidth,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        _AppDimensions.radiusCard,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            _close();
                            widget.onRename();
                          },
                          child: Container(
                            width: _actionsWidth,
                            height: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xFF2B88D8),
                              borderRadius: BorderRadius.circular(
                                _AppDimensions.radiusCard,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'Rename',
                              style: TextStyle(
                                color: _AppColors.backgroundWhite,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 100),
                  curve: Curves.easeOutCubic,
                  top: 0,
                  bottom: 0,
                  left: _dragOffset,
                  right: -_dragOffset,
                  child: GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      setState(() {
                        _dragOffset = (_dragOffset + details.delta.dx).clamp(
                          -_actionsWidth,
                          0.0,
                        );
                      });
                    },
                    onHorizontalDragEnd: (details) {
                      setState(() {
                        if (_dragOffset < -_actionsWidth / 2) {
                          _dragOffset = -_actionsWidth;
                        } else {
                          _dragOffset = 0.0;
                        }
                      });
                    },
                    onTap: () {
                      if (_dragOffset < 0) {
                        _close();
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MonitoringScreen(
                              panelId: widget.panelId,
                              initialStatus: widget.preloadedStatus,
                              initialLastUpdated: widget.lastUpdatedTime,
                            ),
                          ),
                        );
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: _AppColors.backgroundWhite,
                        borderRadius: BorderRadius.circular(
                          _AppDimensions.radiusCard,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _AppColors.cardShadow.withValues(
                              alpha: _AppDimensions.shadowAlphaCard,
                            ),
                            spreadRadius: 2,
                            blurRadius: 3,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: _AppDimensions.spacingStandard),
                          Expanded(
                            child: Transform.translate(
                              offset: Offset(-_dragOffset, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    widget.title,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  const Text(
                                    _AppStrings.individualValueLabel,
                                    style: TextStyle(
                                      fontSize: _AppDimensions.fontCaption,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 250),
                                transitionBuilder: (child, animation) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: SlideTransition(
                                      position: Tween<Offset>(
                                        begin: const Offset(0.0, 0.1),
                                        end: Offset.zero,
                                      ).animate(animation),
                                      child: child,
                                    ),
                                  );
                                },
                                child: Text(
                                  widget.value < 1.0
                                      ? widget.value.toStringAsFixed(2)
                                      : widget.value.toStringAsFixed(1),
                                  key: ValueKey<double>(widget.value),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: _AppDimensions.fontValueLarge,
                                  ),
                                ),
                              ),
                              const Text(
                                _AppStrings.unitKwhUpper,
                                style: TextStyle(
                                  fontSize: _AppDimensions.fontSubtitle,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: _AppDimensions.spacingStandard),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
