///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'English'
	String get locale_en => 'English';

	/// en: 'Español'
	String get locale_es => 'Español';

	/// en: 'Odia'
	String get locale_or => 'Odia';

	/// en: '(zero) {No devices found} (one) {Found $n device} (many) {Found $n devices} (other) {Found $n devices}'
	String foundDevices({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		zero: 'No devices found',
		one: 'Found ${n} device',
		many: 'Found ${n} devices',
		other: 'Found ${n} devices',
	);

	/// en: '(zero) {Currently sharing no file} (one) {Currently sharing $n file} (many) {Currently sharing $n files} (other) {Currently sharing $n files}'
	String receiveShareFiles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		zero: 'Currently sharing no file',
		one: 'Currently sharing ${n} file',
		many: 'Currently sharing ${n} files',
		other: 'Currently sharing ${n} files',
	);

	/// en: '(zero) {You are currently sharing no file} (one) {You are currently sharing $n file} (many) {You are currently sharing $n files} (other) {You are currently sharing $n files}'
	String shareFiles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		zero: 'You are currently sharing no file',
		one: 'You are currently sharing ${n} file',
		many: 'You are currently sharing ${n} files',
		other: 'You are currently sharing ${n} files',
	);

	/// en: 'Downloads'
	String get actionDownloads => 'Downloads';

	/// en: 'App Settings'
	String get actionSettings => 'App Settings';

	/// en: 'Add files'
	String get addFiles => 'Add files';

	/// en: 'Add more files'
	String get addMoreFiles => 'Add more files';

	/// en: 'Address Copied to Clipboard'
	String get addressCopiedMsg => 'Address Copied to Clipboard';

	/// en: 'Quvlox Share'
	String get appTitle => 'Quvlox Share';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Change Language'
	String get changeLanguage => 'Change Language';

	/// en: 'Connect'
	String get connect => 'Connect';

	/// en: 'Copy Address'
	String get copyAddressTooltip => 'Copy Address';

	/// en: 'IP Copied to Clipboard'
	String get copyIpMessage => 'IP Copied to Clipboard';

	/// en: 'Copy IP'
	String get copyIpTooltip => 'Copy IP';

	/// en: 'Counter'
	String get counterAppBarTitle => 'Counter';

	/// en: 'Developed By Shreeman Arjun Made with 💙 Riverpod '
	String get developedBy => 'Developed By Shreeman Arjun \nMade with 💙 Riverpod ';

	/// en: 'No'
	String get dialogActionNo => 'No';

	/// en: 'Yes'
	String get dialogActionYes => 'Yes';

	/// en: 'Downloads'
	String get downloads => 'Downloads';

	/// en: 'Enter IP'
	String get enterIp => 'Enter IP';

	/// en: 'Enter Port'
	String get enterPort => 'Enter Port';

	/// en: 'IP'
	String get ipLablel => 'IP';

	/// en: 'Manually Add'
	String get manuallyAdd => 'Manually Add';

	/// en: 'No devices in the network!'
	String get noDevicesinNetwork => 'No devices in the network!';

	/// en: 'No files selected'
	String get noFileSelected => 'No files selected';

	/// en: 'No files selected yet'
	String get noFilesSelectedYet => 'No files selected yet';

	/// en: 'OK'
	String get ok => 'OK';

	/// en: 'OS name Copied to Clipboard'
	String get osCopyMessage => 'OS name Copied to Clipboard';

	/// en: 'OS Name'
	String get osLable => 'OS Name';

	/// en: 'Copy OS Name'
	String get osTooltip => 'Copy OS Name';

	/// en: 'OS Version'
	String get osVersionLabel => 'OS Version';

	/// en: 'OS version Copied to Clipboard'
	String get osVersionMsg => 'OS version Copied to Clipboard';

	/// en: 'Copy OS Version'
	String get osVersiontooltip => 'Copy OS Version';

	/// en: 'Port'
	String get portLabel => 'Port';

	/// en: 'Port Copied to Clipboard'
	String get portMessage => 'Port Copied to Clipboard';

	/// en: 'Copy Port'
	String get portTolltip => 'Copy Port';

	/// en: 'QR Scan'
	String get qrScan => 'QR Scan';

	/// en: 'QR Scanner not supported in desktop.Please connect manually.'
	String get qrscannotSupported => 'QR Scanner not supported in desktop.Please connect manually.';

	/// en: 'Receive'
	String get receiveLbl => 'Receive';

	/// en: 'Report'
	String get report => 'Report';

	/// en: 'Report a Bug'
	String get reportABug => 'Report a Bug';

	/// en: 'If you find bugs/issues or suggestions, please file a report to github issues.'
	String get reportDescription => 'If you find bugs/issues or suggestions, please file a report to github issues.';

	/// en: 'Rescan'
	String get rescan => 'Rescan';

	/// en: 'Scanning all device in your network'
	String get scanningNetwork => 'Scanning all device in your network';

	/// en: 'Send'
	String get sendLbl => 'Send';

	/// en: 'Server stopped'
	String get sendStateServerStopped => 'Server stopped';

	/// en: 'Setting up server to share your files'
	String get settingUpServer => 'Setting up server to share your files';

	/// en: 'Settings'
	String get settingsPage => 'Settings';

	/// en: 'You can access the server by following infomation '
	String get shareInfoMessage => 'You can access the server by following infomation ';

	/// en: 'Share on Web'
	String get shareOnWeb => 'Share on Web';

	/// en: 'Please visit the below link in a browser to acess all you shared files'
	String get shareWebMsg => 'Please visit the below link in a browser to acess all you shared files';

	/// en: 'Show files'
	String get showFiles => 'Show files';

	/// en: 'Stop Sharing'
	String get stopSharing => 'Stop Sharing';

	/// en: 'Are you sure to stop sharing?'
	String get stopSharingTitle => 'Are you sure to stop sharing?';

	/// en: 'Switch Theme'
	String get switchTheme => 'Switch Theme';

	/// en: 'Please make sure you have connected to same wifi.'
	String get wifiWarning => 'Please make sure you have connected to same wifi.';

	/// en: 'العربية'
	String get locale_ar => 'العربية';

	/// en: 'Device Identity'
	String get deviceIdentity => 'Device Identity';

	/// en: 'Device Name'
	String get deviceNameLabel => 'Device Name';

	/// en: 'Set your device identifier'
	String get deviceNameHint => 'Set your device identifier';

	/// en: 'Server Behavior'
	String get serverBehavior => 'Server Behavior';

	/// en: 'Auto-Start Server'
	String get autoStartServer => 'Auto-Start Server';

	/// en: 'Start the server as soon as files are selected'
	String get autoStartServerHint => 'Start the server as soon as files are selected';

	/// en: 'Storage'
	String get storageSection => 'Storage';

	/// en: 'Download Location'
	String get downloadLocation => 'Download Location';

	/// en: 'System Default'
	String get systemDefault => 'System Default';

	/// en: 'Appearance'
	String get appearanceSection => 'Appearance';

	/// en: 'Theme Mode'
	String get themeMode => 'Theme Mode';

	/// en: 'Theme Accent'
	String get themeAccent => 'Theme Accent';

	/// en: 'Change Color'
	String get changeColor => 'Change Color';

	/// en: 'Preferences'
	String get preferences => 'Preferences';

	/// en: 'Edit Device Name'
	String get editDeviceName => 'Edit Device Name';

	/// en: 'This name is visible to the other devices on your network.'
	String get editDeviceNameHint => 'This name is visible to the other devices on your network.';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Pick a Custom Color'
	String get pickCustomColor => 'Pick a Custom Color';

	/// en: 'Select a color to generate your unique theme.'
	String get pickCustomColorHint => 'Select a color to generate your unique theme.';

	/// en: '$n selected'
	String selectedCount({required Object n}) => '${n} selected';

	/// en: 'Clear History'
	String get clearHistory => 'Clear History';

	/// en: 'File not found'
	String get fileNotFound => 'File not found';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Download All'
	String get downloadAll => 'Download All';

	/// en: 'Host'
	String get hostLabel => 'Host';

	/// en: 'Go to sender'
	String get goToSender => 'Go to sender';

	/// en: 'No Downloads Yet'
	String get noDownloadsYet => 'No Downloads Yet';

	/// en: 'Files you receive will appear here.'
	String get noDownloadsHint => 'Files you receive will appear here.';

	/// en: 'Recently Shared'
	String get recentlyShared => 'Recently Shared';

	/// en: 'Clear'
	String get clearAll => 'Clear';

	/// en: 'This session'
	String get thisSession => 'This session';

	/// en: 'Transfer log'
	String get transferLog => 'Transfer log';

	/// en: 'Privacy'
	String get privacyTitle => 'Privacy';

	/// en: 'Shortcuts'
	String get shortcutsTitle => 'Shortcuts';

	/// en: 'Push'
	String get pushAction => 'Push';

	/// en: 'Restart Discovery'
	String get restartDiscovery => 'Restart Discovery';

	/// en: 'Active Uploads'
	String get activeUploads => 'Active Uploads';

	/// en: 'Nearby Recipients'
	String get nearbyRecipients => 'Nearby Recipients';

	/// en: 'Discovery Error'
	String get discoveryError => 'Discovery Error';

	/// en: 'Looking for nearby devices...'
	String get lookingForDevices => 'Looking for nearby devices...';

	/// en: 'Start Server'
	String get startServer => 'Start Server';

	/// en: 'Download'
	String get downloadAction => 'Download';

	/// en: 'Open'
	String get openAction => 'Open';

	/// en: 'Paused $percent%'
	String pausedPercent({required Object percent}) => 'Paused ${percent}%';

	/// en: 'Stitching...'
	String get stitching => 'Stitching...';

	/// en: 'Enter device name'
	String get enterDeviceName => 'Enter device name';

	/// en: 'App Settings'
	String get appSettings => 'App Settings';

	/// en: 'size: $size'
	String fileSizeLabel({required Object size}) => 'size: ${size}';

	/// en: 'Accept'
	String get acceptConnection => 'Accept';

	/// en: 'Reject'
	String get rejectConnection => 'Reject';

	/// en: 'Device name copied'
	String get deviceNameCopied => 'Device name copied';

	/// en: 'Try again'
	String get tryAgain => 'Try again';

	/// en: 'Try again later.'
	String get tryAgainLater => 'Try again later.';

	/// en: 'Confirm'
	String get confirmAction => 'Confirm';

	/// en: 'Add folder'
	String get addFolder => 'Add folder';

	/// en: 'Clipboard'
	String get clipboard => 'Clipboard';

	/// en: 'READY · LOCAL NETWORK ONLY'
	String get readyKicker => 'READY · LOCAL NETWORK ONLY';

	/// en: 'Server Management'
	String get serverManagement => 'Server Management';

	/// en: 'Confirm Receiver'
	String get confirmReceiver => 'Confirm Receiver';

	/// en: 'Confirm Sender'
	String get confirmSender => 'Confirm Sender';

	/// en: 'Info'
	String get tabInfo => 'Info';

	/// en: 'Remote Files'
	String get tabRemoteFiles => 'Remote Files';

	/// en: 'My Files'
	String get tabMyFiles => 'My Files';

	/// en: 'Done'
	String get doneAction => 'Done';

	/// en: '$n Files Selected'
	String filesSelected({required Object n}) => '${n} Files Selected';

	/// en: 'Total Size: $size'
	String totalSize({required Object size}) => 'Total Size: ${size}';

	/// en: 'wants to connect with you'
	String get connectionRequest => 'wants to connect with you';

	/// en: 'Name'
	String get labelName => 'Name';

	/// en: 'IP'
	String get labelIp => 'IP';

	/// en: 'Port'
	String get labelPort => 'Port';

	/// en: 'OS'
	String get labelOs => 'OS';

	/// en: 'Version'
	String get labelVersion => 'Version';

	/// en: 'Code Saved!'
	String get scanCodeSaved => 'Code Saved!';

	/// en: 'Align QR within frame'
	String get scanAlignHint => 'Align QR within frame';

	/// en: 'Check again'
	String get checkAgain => 'Check again';

	/// en: 'No local network. This device is not on Wi-Fi or a LAN, so no other device can reach it. Join the same network as the other device.'
	String get noLocalNetworkMessage => 'No local network. This device is not on Wi-Fi or a LAN, so no other device can reach it. Join the same network as the other device.';

	/// en: 'No requests yet.'
	String get noRequestsYet => 'No requests yet.';

	/// en: 'Add some files to start sharing your world!'
	String get addFilesToStartSharing => 'Add some files to start sharing your world!';

	/// en: 'Back'
	String get backTooltip => 'Back';

	/// en: 'Language not supported'
	String get languageNotSupported => 'Language not supported';

	/// en: 'Connection timeout'
	String get errorTimeout => 'Connection timeout';

	/// en: 'Unable to connect to the server. Please try again later.'
	String get errorServerUnreachable => 'Unable to connect to the server. Please try again later.';

	/// en: 'Check your internet connection reliability.'
	String get errorInternetReliability => 'Check your internet connection reliability.';

	/// en: 'Please update your OS or add a certificate.'
	String get errorCertificate => 'Please update your OS or add a certificate.';

	/// en: 'Something went wrong. Please try again later.'
	String get errorSomethingWrong => 'Something went wrong. Please try again later.';

	/// en: 'Request cancelled'
	String get errorRequestCancelled => 'Request cancelled';

	/// en: 'Please check your internet connection.'
	String get errorCheckInternet => 'Please check your internet connection.';

	/// en: 'Instant Local Sharing'
	String get splashTagline => 'Instant Local Sharing';

	/// en: 'Starting...'
	String get splashInitial => 'Starting...';

	/// en: 'Sharez is starting...'
	String get splashStarting => 'Sharez is starting...';

	/// en: 'Preparing storage...'
	String get splashPreparingStorage => 'Preparing storage...';

	/// en: 'Applying settings...'
	String get splashApplyingSettings => 'Applying settings...';

	/// en: 'Securing storage...'
	String get splashSecuringStorage => 'Securing storage...';

	/// en: 'Opening data box...'
	String get splashOpeningData => 'Opening data box...';

	/// en: 'Finalizing setups...'
	String get splashFinalizing => 'Finalizing setups...';

	/// en: 'Ready'
	String get splashDone => 'Ready';

	/// en: 'Initialization failed'
	String get splashFailed => 'Initialization failed';

	/// en: 'Send Files'
	String get traySendFiles => 'Send Files';

	/// en: 'Receive Files'
	String get trayReceiveFiles => 'Receive Files';

	/// en: 'Download History'
	String get trayDownloadHistory => 'Download History';

	/// en: 'Close Quvlox Share'
	String get trayClose => 'Close Quvlox Share';

	/// en: 'Quvlox Share - Portal'
	String get portalTitle => 'Quvlox Share - Portal';

	/// en: '$device is sharing'
	String portalSharingNow({required Object device}) => '${device} is sharing';

	/// en: 'Device Info'
	String get portalDeviceInfo => 'Device Info';

	/// en: 'Address'
	String get portalAddress => 'Address';

	/// en: 'Hostname'
	String get portalHostname => 'Hostname';

	/// en: 'Secure peer-to-peer sharing enabled. Files are served directly from the device.'
	String get portalSecureNote => 'Secure peer-to-peer sharing enabled. Files are served directly from the device.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'locale_en' => 'English',
			'locale_es' => 'Español',
			'locale_or' => 'Odia',
			'foundDevices' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, zero: 'No devices found', one: 'Found ${n} device', many: 'Found ${n} devices', other: 'Found ${n} devices', ), 
			'receiveShareFiles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, zero: 'Currently sharing no file', one: 'Currently sharing ${n} file', many: 'Currently sharing ${n} files', other: 'Currently sharing ${n} files', ), 
			'shareFiles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, zero: 'You are currently sharing no file', one: 'You are currently sharing ${n} file', many: 'You are currently sharing ${n} files', other: 'You are currently sharing ${n} files', ), 
			'actionDownloads' => 'Downloads',
			'actionSettings' => 'App Settings',
			'addFiles' => 'Add files',
			'addMoreFiles' => 'Add more files',
			'addressCopiedMsg' => 'Address Copied to Clipboard',
			'appTitle' => 'Quvlox Share',
			'cancel' => 'Cancel',
			'changeLanguage' => 'Change Language',
			'connect' => 'Connect',
			'copyAddressTooltip' => 'Copy Address',
			'copyIpMessage' => 'IP Copied to Clipboard',
			'copyIpTooltip' => 'Copy IP',
			'counterAppBarTitle' => 'Counter',
			'developedBy' => 'Developed By Shreeman Arjun \nMade with 💙 Riverpod ',
			'dialogActionNo' => 'No',
			'dialogActionYes' => 'Yes',
			'downloads' => 'Downloads',
			'enterIp' => 'Enter IP',
			'enterPort' => 'Enter Port',
			'ipLablel' => 'IP',
			'manuallyAdd' => 'Manually Add',
			'noDevicesinNetwork' => 'No devices in the network!',
			'noFileSelected' => 'No files selected',
			'noFilesSelectedYet' => 'No files selected yet',
			'ok' => 'OK',
			'osCopyMessage' => 'OS name Copied to Clipboard',
			'osLable' => 'OS Name',
			'osTooltip' => 'Copy OS Name',
			'osVersionLabel' => 'OS Version',
			'osVersionMsg' => 'OS version Copied to Clipboard',
			'osVersiontooltip' => 'Copy OS Version',
			'portLabel' => 'Port',
			'portMessage' => 'Port Copied to Clipboard',
			'portTolltip' => 'Copy Port',
			'qrScan' => 'QR Scan',
			'qrscannotSupported' => 'QR Scanner not supported in desktop.Please connect manually.',
			'receiveLbl' => 'Receive',
			'report' => 'Report',
			'reportABug' => 'Report a Bug',
			'reportDescription' => 'If you find bugs/issues or suggestions, please file a report to github issues.',
			'rescan' => 'Rescan',
			'scanningNetwork' => 'Scanning all device in your network',
			'sendLbl' => 'Send',
			'sendStateServerStopped' => 'Server stopped',
			'settingUpServer' => 'Setting up server to share your files',
			'settingsPage' => 'Settings',
			'shareInfoMessage' => 'You can access the server by following infomation ',
			'shareOnWeb' => 'Share on Web',
			'shareWebMsg' => 'Please visit the below link in a browser to acess all you shared files',
			'showFiles' => 'Show files',
			'stopSharing' => 'Stop Sharing',
			'stopSharingTitle' => 'Are you sure to stop sharing?',
			'switchTheme' => 'Switch Theme',
			'wifiWarning' => 'Please make sure you have connected to same wifi.',
			'locale_ar' => 'العربية',
			'deviceIdentity' => 'Device Identity',
			'deviceNameLabel' => 'Device Name',
			'deviceNameHint' => 'Set your device identifier',
			'serverBehavior' => 'Server Behavior',
			'autoStartServer' => 'Auto-Start Server',
			'autoStartServerHint' => 'Start the server as soon as files are selected',
			'storageSection' => 'Storage',
			'downloadLocation' => 'Download Location',
			'systemDefault' => 'System Default',
			'appearanceSection' => 'Appearance',
			'themeMode' => 'Theme Mode',
			'themeAccent' => 'Theme Accent',
			'changeColor' => 'Change Color',
			'preferences' => 'Preferences',
			'editDeviceName' => 'Edit Device Name',
			'editDeviceNameHint' => 'This name is visible to the other devices on your network.',
			'save' => 'Save',
			'pickCustomColor' => 'Pick a Custom Color',
			'pickCustomColorHint' => 'Select a color to generate your unique theme.',
			'selectedCount' => ({required Object n}) => '${n} selected',
			'clearHistory' => 'Clear History',
			'fileNotFound' => 'File not found',
			'retry' => 'Retry',
			'downloadAll' => 'Download All',
			'hostLabel' => 'Host',
			'goToSender' => 'Go to sender',
			'noDownloadsYet' => 'No Downloads Yet',
			'noDownloadsHint' => 'Files you receive will appear here.',
			'recentlyShared' => 'Recently Shared',
			'clearAll' => 'Clear',
			'thisSession' => 'This session',
			'transferLog' => 'Transfer log',
			'privacyTitle' => 'Privacy',
			'shortcutsTitle' => 'Shortcuts',
			'pushAction' => 'Push',
			'restartDiscovery' => 'Restart Discovery',
			'activeUploads' => 'Active Uploads',
			'nearbyRecipients' => 'Nearby Recipients',
			'discoveryError' => 'Discovery Error',
			'lookingForDevices' => 'Looking for nearby devices...',
			'startServer' => 'Start Server',
			'downloadAction' => 'Download',
			'openAction' => 'Open',
			'pausedPercent' => ({required Object percent}) => 'Paused ${percent}%',
			'stitching' => 'Stitching...',
			'enterDeviceName' => 'Enter device name',
			'appSettings' => 'App Settings',
			'fileSizeLabel' => ({required Object size}) => 'size: ${size}',
			'acceptConnection' => 'Accept',
			'rejectConnection' => 'Reject',
			'deviceNameCopied' => 'Device name copied',
			'tryAgain' => 'Try again',
			'tryAgainLater' => 'Try again later.',
			'confirmAction' => 'Confirm',
			'addFolder' => 'Add folder',
			'clipboard' => 'Clipboard',
			'readyKicker' => 'READY · LOCAL NETWORK ONLY',
			'serverManagement' => 'Server Management',
			'confirmReceiver' => 'Confirm Receiver',
			'confirmSender' => 'Confirm Sender',
			'tabInfo' => 'Info',
			'tabRemoteFiles' => 'Remote Files',
			'tabMyFiles' => 'My Files',
			'doneAction' => 'Done',
			'filesSelected' => ({required Object n}) => '${n} Files Selected',
			'totalSize' => ({required Object size}) => 'Total Size: ${size}',
			'connectionRequest' => 'wants to connect with you',
			'labelName' => 'Name',
			'labelIp' => 'IP',
			'labelPort' => 'Port',
			'labelOs' => 'OS',
			'labelVersion' => 'Version',
			'scanCodeSaved' => 'Code Saved!',
			'scanAlignHint' => 'Align QR within frame',
			'checkAgain' => 'Check again',
			'noLocalNetworkMessage' => 'No local network. This device is not on Wi-Fi or a LAN, so no other device can reach it. Join the same network as the other device.',
			'noRequestsYet' => 'No requests yet.',
			'addFilesToStartSharing' => 'Add some files to start sharing your world!',
			'backTooltip' => 'Back',
			'languageNotSupported' => 'Language not supported',
			'errorTimeout' => 'Connection timeout',
			'errorServerUnreachable' => 'Unable to connect to the server. Please try again later.',
			'errorInternetReliability' => 'Check your internet connection reliability.',
			'errorCertificate' => 'Please update your OS or add a certificate.',
			'errorSomethingWrong' => 'Something went wrong. Please try again later.',
			'errorRequestCancelled' => 'Request cancelled',
			'errorCheckInternet' => 'Please check your internet connection.',
			'splashTagline' => 'Instant Local Sharing',
			'splashInitial' => 'Starting...',
			'splashStarting' => 'Sharez is starting...',
			'splashPreparingStorage' => 'Preparing storage...',
			'splashApplyingSettings' => 'Applying settings...',
			'splashSecuringStorage' => 'Securing storage...',
			'splashOpeningData' => 'Opening data box...',
			'splashFinalizing' => 'Finalizing setups...',
			'splashDone' => 'Ready',
			'splashFailed' => 'Initialization failed',
			'traySendFiles' => 'Send Files',
			'trayReceiveFiles' => 'Receive Files',
			'trayDownloadHistory' => 'Download History',
			'trayClose' => 'Close Quvlox Share',
			'portalTitle' => 'Quvlox Share - Portal',
			'portalSharingNow' => ({required Object device}) => '${device} is sharing',
			'portalDeviceInfo' => 'Device Info',
			'portalAddress' => 'Address',
			'portalHostname' => 'Hostname',
			'portalSecureNote' => 'Secure peer-to-peer sharing enabled. Files are served directly from the device.',
			_ => null,
		};
	}
}
