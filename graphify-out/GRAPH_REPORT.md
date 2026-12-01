# Graph Report - WP_Sayim  (2026-12-01)

## Corpus Check
- 154 files · ~308,413 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 47 file(s) not represented in the graph (top: (none) 9, .xml 9, .wasm 7)
- WARNING: 47 of 201 files seen (23%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1639 nodes · 2319 edges · 94 communities (73 shown, 21 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 7 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Community 0
- Community 1
- Community 2
- Community 3
- Community 4
- Community 5
- Community 6
- Community 7
- Community 8
- Community 9
- Community 10
- Community 11
- Community 12
- Community 13
- Community 14
- Community 15
- Community 16
- Community 17
- Community 18
- Community 19
- Community 20
- Community 21
- Community 22
- Community 23
- Community 24
- Community 25
- Community 26
- Community 27
- Community 28
- Community 29
- Community 30
- Community 31
- Community 32
- Community 33
- Community 34
- Community 35
- Community 36
- Community 37
- Community 38
- Community 39
- Community 40
- Community 41
- Community 42
- Community 43
- Community 44
- Community 45
- Community 46
- Community 47
- Community 48
- Community 49
- Community 50
- Community 51
- Community 52
- Community 53
- Community 54
- Community 55
- Community 56
- Community 57
- Community 58
- Community 59
- Community 60
- Community 61
- Community 62
- Community 63
- Community 64
- Community 65
- Community 66
- Community 67
- Community 68
- Community 69
- Community 70
- Community 71
- Community 72
- Community 73
- Community 74
- Community 75
- Community 79
- Community 82
- Community 83
- Community 84
- Community 85
- Community 86
- Community 87
- Community 88

## God Nodes (most connected - your core abstractions)
1. `LanguageService` - 34 edges
2. `AppUser` - 23 edges
3. `dependencies` - 23 edges
4. `StorageService` - 18 edges
5. `ThemeService` - 17 edges
6. `FirestoreClient` - 13 edges
7. `sendNotificationAndLog()` - 11 edges
8. `fetch()` - 10 edges
9. `flutter_launcher_icons` - 8 edges
10. `FCMClient` - 7 edges

## Surprising Connections (you probably didn't know these)
- `initClients()` --calls--> `FCMClient`  [EXTRACTED]
  cloudflare-worker/src/index.js → cloudflare-worker/src/fcm.js
- `initClients()` --calls--> `AuthClient`  [EXTRACTED]
  cloudflare-worker/src/index.js → cloudflare-worker/src/firebase-auth-admin.js
- `cronCleanupOldBackups()` --calls--> `getAccessToken()`  [EXTRACTED]
  cloudflare-worker/src/index.js → cloudflare-worker/src/firebase-auth.js
- `cronWeeklyFirestoreBackup()` --calls--> `getAccessToken()`  [EXTRACTED]
  cloudflare-worker/src/index.js → cloudflare-worker/src/firebase-auth.js
- `initClients()` --calls--> `getAccessToken()`  [EXTRACTED]
  cloudflare-worker/src/index.js → cloudflare-worker/src/firebase-auth.js

## Import Cycles
- None detected.

## Communities (94 total, 21 thin omitted)

### Community 0 - "Community 0"
Cohesion: 0.06
Nodes (39): FCMClient, AuthClient, base64urlEncode(), getAccessToken(), importPrivateKey(), verifyIdToken(), deleteField(), FirestoreClient (+31 more)

### Community 1 - "Community 1"
Cohesion: 0.06
Nodes (40): _PresetLocationPickerSheet, _PresetLocationPickerSheetState, LoginPage, _LoginPageState, RegisterPage, _RegisterPageState, HomePage, _HomePageState (+32 more)

### Community 2 - "Community 2"
Cohesion: 0.04
Nodes (38): build, _buildAnimatedContent, _buildGreeting, _buildLocationBadge, _buildMonthNavigator, _buildRecentNoteLocationButton, _buildRecentNotes, _buildStaticContent (+30 more)

### Community 3 - "Community 3"
Cohesion: 0.05
Nodes (42): alreadySelectedPersonel, alreadySelectedYonetici, availableGroups, build, _buildUserCard, busyUserIds, _calculateWage, _configs (+34 more)

### Community 4 - "Community 4"
Cohesion: 0.05
Nodes (24): AppRouter, _AppRouterState, _authService, build, _buildHomeForRole, _buildSplashScreen, _checkAndPromptNotificationPermission, createState (+16 more)

### Community 5 - "Community 5"
Cohesion: 0.05
Nodes (35): activateUser, approveUser, _auth, authStateChanges, _cfApi, changePassword, createUser, currentFirebaseUser (+27 more)

### Community 6 - "Community 6"
Cohesion: 0.05
Nodes (38): getCityInnerPayment, getCityOuterPayment, getCustomThemeColor, getDeviceId, getLanguage, getLastManagerTab, getLastManagerTabForCity, getLastPanel (+30 more)

### Community 7 - "Community 7"
Cohesion: 0.05
Nodes (36): build, _buildAnimatedContent, _buildGreeting, _buildLocationBadge, _buildMonthNavigator, _buildRecentNoteLocationButton, _buildRecentNotes, _buildStaticContent (+28 more)

### Community 8 - "Community 8"
Cohesion: 0.05
Nodes (35): _allUsers, _authService, build, _buildSectionTitle, _busyUserIds, createState, currentUser, _davetService (+27 more)

### Community 9 - "Community 9"
Cohesion: 0.05
Nodes (38): _allUsers, _authService, build, _buildSectionTitle, _busyUserIds, CreateSayimPage, _CreateSayimPageState, createState (+30 more)

### Community 10 - "Community 10"
Cohesion: 0.05
Nodes (37): _addressController, _allUsers, _authService, _buildLabel, _buildPermissionCheckbox, _buildTextField, createState, currentUser (+29 more)

### Community 11 - "Community 11"
Cohesion: 0.06
Nodes (35): _allUsers, _authService, build, _buildSectionTitle, _busyUserIds, CreatePastSayimPage, _CreatePastSayimPageState, createState (+27 more)

### Community 12 - "Community 12"
Cohesion: 0.06
Nodes (28): _appVersion, build, _buildAboutSection, _buildDeleteAccountTile, _buildLangChip, _buildLanguageTile, _buildLogoutTile, _buildNotificationHelpTile (+20 more)

### Community 13 - "Community 13"
Cohesion: 0.06
Nodes (33): _calculateEndDateTime, city, copyWith, createdAt, createdBy, date, _endDateTime, firmaAdi (+25 more)

### Community 14 - "Community 14"
Cohesion: 0.06
Nodes (33): active, address, city, copyWith, createdAt, createdBy, defaultWage, email (+25 more)

### Community 15 - "Community 15"
Cohesion: 0.06
Nodes (29): _animController, _authService, build, _buildCombinedCheckbox, _buildErrorMessage, _buildForm, _buildPendingState, _buildRegisterButton (+21 more)

### Community 16 - "Community 16"
Cohesion: 0.07
Nodes (25): build, _buildTextField, createState, currentUser, dispose, _formKey, GlobalSettingsPage, _GlobalSettingsPageState (+17 more)

### Community 17 - "Community 17"
Cohesion: 0.07
Nodes (26): _allStaff, build, _calculateDistance, createState, currentUser, _endLocation, _fetchStaff, _getLocationString (+18 more)

### Community 18 - "Community 18"
Cohesion: 0.07
Nodes (24): _animController, _authService, _buildErrorMessage, _buildForm, _buildLoginButton, _buildLogo, _checkLockoutStatus, createState (+16 more)

### Community 19 - "Community 19"
Cohesion: 0.07
Nodes (26): AuthService, _approvedUsers, _approveUser, _authService, build, _buildEmptyState, _buildPendingUserCard, _buildSearchBar (+18 more)

### Community 20 - "Community 20"
Cohesion: 0.07
Nodes (25): build, createState, _currentLocation, dispose, encodedPolyline, _fitBounds, _initLocationTracking, initState (+17 more)

### Community 21 - "Community 21"
Cohesion: 0.08
Nodes (17): _authService, _buildDavetList, _confirmDeleteSayim, createState, currentUser, _davetService, dispose, _exportSayimRaporu (+9 more)

### Community 22 - "Community 22"
Cohesion: 0.10
Nodes (15): showWebNotification, contains, hasPushManager, isIOS, isMobileBrowser, isPWA, isStandalone, requiresEmailForNotifications (+7 more)

### Community 23 - "Community 23"
Cohesion: 0.08
Nodes (15): appNavigatorKey, build, createState, DayTrackApp, _DayTrackAppState, dispose, _firebaseMessagingBackgroundHandler, init (+7 more)

### Community 24 - "Community 24"
Cohesion: 0.08
Nodes (19): _addJsEventListener, _auth, clearToken, _firestore, getNotificationsByUser, getTokenForRegistration, initialize, _isInitialized (+11 more)

### Community 25 - "Community 25"
Cohesion: 0.08
Nodes (22): AddPersonToSayimPage, _AddPersonToSayimPageState, _alreadySelectedPersonel, _alreadySelectedYonetici, _authService, _availableUsers, build, _busyUserIds (+14 more)

### Community 26 - "Community 26"
Cohesion: 0.08
Nodes (20): build, _confirmSelection, createState, _currentLocation, dispose, _getAddressFromCoordinates, _goToCurrentLocation, initialLocation (+12 more)

### Community 27 - "Community 27"
Cohesion: 0.09
Nodes (21): _authService, build, _buildLabel, createState, currentUser, dispose, EditUserDialog, _EditUserDialogState (+13 more)

### Community 28 - "Community 28"
Cohesion: 0.08
Nodes (23): copyWith, createdAt, Davet, DavetRole, DavetStatus, fromFirestore, grupId, id (+15 more)

### Community 29 - "Community 29"
Cohesion: 0.09
Nodes (23): _authService, build, _buildSummaryRow, createState, currentUser, _davetService, _exportAylikRapor, ExportSayimPage (+15 more)

### Community 30 - "Community 30"
Cohesion: 0.09
Nodes (15): build, _buildBody, createState, _currentPanel, currentUser, didUpdateWidget, initialPanel, initState (+7 more)

### Community 31 - "Community 31"
Cohesion: 0.09
Nodes (22): dependencies, cloud_firestore, cupertino_icons, file_saver, firebase_auth, firebase_core, firebase_messaging, flutter_colorpicker (+14 more)

### Community 32 - "Community 32"
Cohesion: 0.10
Nodes (16): _buildMonthNavigator, createState, _currentMonth, currentUser, _currentYear, dispose, initState, lang (+8 more)

### Community 33 - "Community 33"
Cohesion: 0.12
Nodes (10): AppTheme, _applyTheme, AppThemeType, _currentTheme, getThemeColorPreview, getThemeName, setTheme, _storage (+2 more)

### Community 34 - "Community 34"
Cohesion: 0.10
Nodes (14): _authService, build, createState, currentUser, _deletedUsers, initState, isEmbedded, _isLoading (+6 more)

### Community 35 - "Community 35"
Cohesion: 0.10
Nodes (15): _authService, build, _buildTabBar, _buildTabContent, createState, currentUser, dispose, initState (+7 more)

### Community 36 - "Community 36"
Cohesion: 0.11
Nodes (16): _cfApi, closeSayim, createPastSayimFull, createSayim, deleteSayimFull, _firestore, getBusyUsersOnDate, getSayimFuture (+8 more)

### Community 37 - "Community 37"
Cohesion: 0.11
Nodes (16): acceptDavet, _cfApi, createDavet, DavetService, declineDavet, deleteDavet, _firestore, getDavetlerBySayim (+8 more)

### Community 38 - "Community 38"
Cohesion: 0.11
Nodes (17): accent, accentLight, AppColors, background, card, cardLight, cityInner, cityOuter (+9 more)

### Community 39 - "Community 39"
Cohesion: 0.11
Nodes (14): AppUser, build, _confirmDelete, createState, currentUser, dispose, isEmbedded, lang (+6 more)

### Community 40 - "Community 40"
Cohesion: 0.11
Nodes (14): _acceptDavet, build, _buildDavetCard, _buildEmptyState, _buildList, createState, currentUser, _davetService (+6 more)

### Community 41 - "Community 41"
Cohesion: 0.11
Nodes (15): _baseUrl, CloudflareApiService, deleteUserAuth, _getIdToken, _instance, notifyApproval, notifyDavetCancelled, notifyDavetCreated (+7 more)

### Community 42 - "Community 42"
Cohesion: 0.12
Nodes (6): build, _buildSectionTitle, currentUser, lang, storage, themeService

### Community 43 - "Community 43"
Cohesion: 0.12
Nodes (12): MonthlyData, build, _buildDayHeaders, _buildWeekRow, day, isFuture, isToday, lang (+4 more)

### Community 44 - "Community 44"
Cohesion: 0.14
Nodes (11): copyWith, fromFirestore, id, isCityCenter, locationUrl, not, sayimId, sehirIciDisi (+3 more)

### Community 45 - "Community 45"
Cohesion: 0.15
Nodes (6): LanguageService, ThemeService, currentUser, lang, storage, themeService

### Community 46 - "Community 46"
Cohesion: 0.14
Nodes (8): build, createState, dispose, lang, _locationService, _searchController, _searchQuery, showPresetLocationPicker

### Community 47 - "Community 47"
Cohesion: 0.14
Nodes (9): _deduplicate, empty, getWorkDay, getWorkDaysForDay, month, totalDays, totalEarnings, workDays (+1 more)

### Community 48 - "Community 48"
Cohesion: 0.14
Nodes (13): copyWith, date, fromJson, grupSaati, isCityCenter, locationUrl, note, payment (+5 more)

### Community 49 - "Community 49"
Cohesion: 0.14
Nodes (13): background_color, description, display, gcm_sender_id, icons, id, name, orientation (+5 more)

### Community 50 - "Community 50"
Cohesion: 0.15
Nodes (11): AppNotification, body, createdAt, fromFirestore, id, isRead, relatedId, title (+3 more)

### Community 51 - "Community 51"
Cohesion: 0.15
Nodes (12): AppSettings, copyWith, fromMap, managerA1SehirDisiWage, managerA1SehirIciWage, managerA2SehirDisiWage, managerA2SehirIciWage, managerA3SehirDisiWage (+4 more)

### Community 52 - "Community 52"
Cohesion: 0.17
Nodes (9): build, _formatMoney, icon, iconColor, label, lang, totalDays, totalEarnings (+1 more)

### Community 53 - "Community 53"
Cohesion: 0.17
Nodes (11): build, initState, build, _onUserSelected, build, build, _calculateOptimizedRoute, _pickLocation (+3 more)

### Community 54 - "Community 54"
Cohesion: 0.18
Nodes (8): addPresetLocation, deletePresetLocation, _doc, _firestore, getPresetLocations, getPresetLocationsOnce, LocationService, updatePresetLocation

### Community 55 - "Community 55"
Cohesion: 0.18
Nodes (8): AppConfig, betaAppUrl, _buildVersion, developerName, installVideoUrl, isBeta, liveAppUrl, settingsVideoUrl

### Community 56 - "Community 56"
Cohesion: 0.18
Nodes (8): _currentLang, dayName, isTurkish, monthName, setLanguage, _storage, tr, StorageService

### Community 57 - "Community 57"
Cohesion: 0.18
Nodes (8): deleteWorkDay, _firestore, getLatestWorkDay, getMonthlyData, getMonthlyDataStream, saveWorkDay, userId, WorkDayRepository

### Community 58 - "Community 58"
Cohesion: 0.22
Nodes (9): devDependencies, wrangler@^4.151.2, name, private, scripts, deploy, dev, version (+1 more)

### Community 59 - "Community 59"
Cohesion: 0.20
Nodes (8): copyWith, fromFirestore, fromMap, id, name, PresetLocation, toMap, url

### Community 60 - "Community 60"
Cohesion: 0.20
Nodes (9): description, environment, sdk, flutter, assets, uses-material-design, name, publish_to (+1 more)

### Community 61 - "Community 61"
Cohesion: 0.22
Nodes (4): build, _buildPlatformSection, lang, _tr

### Community 62 - "Community 62"
Cohesion: 0.22
Nodes (8): AppDateUtils, canViewSayimLocation, combineDateAndTime, daysInMonth, firstWeekdayOfMonth, gridRowCount, isSameDay, isToday

### Community 63 - "Community 63"
Cohesion: 0.25
Nodes (5): _firestore, getSettings, getSettingsOnce, SettingsService, updateSettings

### Community 64 - "Community 64"
Cohesion: 0.25
Nodes (6): AppStrings, dayKeys, getDay, getFormat, getMonth, monthKeys

### Community 65 - "Community 65"
Cohesion: 0.25
Nodes (7): InstallPromptPage, CalendarGrid, _DayCell, CustomTopBar, SummaryCard, _SummaryItem, ManagerDrawer

### Community 66 - "Community 66"
Cohesion: 0.29
Nodes (4): _calculateTotal, optimizeWithMatrix, RouteOptimizer, _twoOptSwap

### Community 67 - "Community 67"
Cohesion: 0.29
Nodes (7): flutter_launcher_icons, adaptive_icon_background, adaptive_icon_foreground, android, image_path, ios, min_sdk_android

### Community 69 - "Community 69"
Cohesion: 0.40
Nodes (5): dev_dependencies, flutter_launcher_icons, flutter_lints, flutter_test, sdk

### Community 70 - "Community 70"
Cohesion: 0.40
Nodes (5): web, background_color, generate, image_path, theme_color

### Community 71 - "Community 71"
Cohesion: 0.50
Nodes (3): include, linter, rules

### Community 73 - "Community 73"
Cohesion: 0.50
Nodes (3): isMobileBrowser, isPWA, requiresEmailForNotifications

### Community 74 - "Community 74"
Cohesion: 0.50
Nodes (3): formatCompanyName, formatTitleCase, StringUtils

## Knowledge Gaps
- **1077 isolated node(s):** `AppColors`, `background`, `surface`, `card`, `cardLight` (+1072 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1282 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **21 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `LanguageService` connect `Community 45` to `Community 2`, `Community 4`, `Community 7`, `Community 8`, `Community 9`, `Community 10`, `Community 11`, `Community 12`, `Community 15`, `Community 16`, `Community 17`, `Community 18`, `Community 19`, `Community 20`, `Community 21`, `Community 23`, `Community 25`, `Community 26`, `Community 27`, `Community 29`, `Community 30`, `Community 32`, `Community 34`, `Community 35`, `Community 39`, `Community 40`, `Community 42`, `Community 43`, `Community 46`, `Community 52`, `Community 56`, `Community 61`?**
  _High betweenness centrality (0.062) - this node is a cross-community bridge._
- **What connects `AppColors`, `background`, `surface` to the rest of the system?**
  _1077 weakly-connected nodes found - possible missing edges._
- **Should `Community 0` be split into smaller, more focused modules?**
  _Cohesion score 0.061507936507936505 - nodes in this community are weakly interconnected._
- **Why does `AppUser` connect `Community 39` to `Community 2`, `Community 3`, `Community 7`, `Community 8`, `Community 9`, `Community 10`, `Community 11`, `Community 14`, `Community 16`, `Community 17`, `Community 19`, `Community 21`, `Community 25`, `Community 27`, `Community 29`, `Community 30`, `Community 32`, `Community 34`, `Community 35`, `Community 40`, `Community 42`, `Community 45`?**
  _High betweenness centrality (0.040) - this node is a cross-community bridge._
- **Should `Community 1` be split into smaller, more focused modules?**
  _Cohesion score 0.05851063829787234 - nodes in this community are weakly interconnected._
- **Why does `StorageService` connect `Community 56` to `Community 33`, `Community 34`, `Community 35`, `Community 4`, `Community 6`, `Community 7`, `Community 39`, `Community 10`, `Community 11`, `Community 42`, `Community 45`, `Community 12`, `Community 16`, `Community 17`, `Community 23`, `Community 29`, `Community 30`?**
  _High betweenness centrality (0.036) - this node is a cross-community bridge._
- **Should `Community 2` be split into smaller, more focused modules?**
  _Cohesion score 0.043478260869565216 - nodes in this community are weakly interconnected._