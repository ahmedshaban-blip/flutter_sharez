///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsOr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsOr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.or,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <or>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsOr _root = this; // ignore: unused_field

	@override 
	TranslationsOr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsOr(meta: meta ?? this.$meta);

	// Translations
	@override String get locale_en => 'English';
	@override String get locale_es => 'Español';
	@override String get locale_or => 'Odia';
	@override String foundDevices({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('or'))(n,
		zero: 'No devices found',
		one: 'Found ${n} device',
		many: 'Found ${n} devices',
		other: 'Found ${n} devices',
	);
	@override String receiveShareFiles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('or'))(n,
		zero: 'Currently sharing no file',
		one: 'Currently sharing ${n} file',
		many: 'Currently sharing ${n} files',
		other: 'Currently sharing ${n} files',
	);
	@override String shareFiles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('or'))(n,
		zero: 'You are currently sharing no file',
		one: 'You are currently sharing ${n} file',
		many: 'You are currently sharing ${n} files',
		other: 'You are currently sharing ${n} files',
	);
	@override String get actionDownloads => 'ଡାଉନଲୋଡ୍';
	@override String get actionSettings => 'ଆପ୍ ସେଟିଂସମୂହ';
	@override String get addFiles => 'ଫାଇଲ୍ ଯୋଡନ୍ତୁ';
	@override String get addMoreFiles => 'ଅଧିକ ଫାଇଲ୍ ଯୋଡନ୍ତୁ';
	@override String get addressCopiedMsg => 'କ୍ଲିପବୋର୍ଡରେ ଠିକଣା କପି ହୋଇଛି';
	@override String get appTitle => 'Quvlox Share';
	@override String get cancel => 'ବାତିଲ୍ କରନ୍ତୁ';
	@override String get changeLanguage => 'ଭାଷା ପରିବର୍ତ୍ତନ କରନ୍ତୁ';
	@override String get connect => 'ସଂଯୋଗ କରନ୍ତୁ ';
	@override String get copyAddressTooltip => 'ଠିକଣା କପି କରନ୍ତୁ';
	@override String get copyIpMessage => 'IP କ୍ଲିପବୋର୍ଡରେ କପି ହୋଇଛି';
	@override String get copyIpTooltip => 'IP କପି କରନ୍ତୁ';
	@override String get counterAppBarTitle => 'Counter';
	@override String get developedBy => 'ଶ୍ରୀମାନ ଅର୍ଜୁନ ଙ୍କ ଦ୍ୱାରା ବିକଶିତ \n 💙 ରିଭରପୋଡ୍ ସହିତ ତିଆରି |';
	@override String get dialogActionNo => 'ନା';
	@override String get dialogActionYes => 'ହଁ';
	@override String get downloads => 'ଡାଉନଲୋଡ୍';
	@override String get enterIp => 'IP ପ୍ରବେଶ କରନ୍ତୁ ';
	@override String get enterPort => 'ପୋର୍ଟ ପ୍ରବେଶ କରନ୍ତୁ ';
	@override String get ipLablel => 'IP';
	@override String get manuallyAdd => 'ମାନୁଆଲ୍ ଯୋଗ କରନ୍ତୁ';
	@override String get noDevicesinNetwork => 'ନେଟୱାର୍କରେ ଡିଭାଇସ୍ କିଛି ନାହିଁ!';
	@override String get noFileSelected => 'କିଛି ଫାଇଲ୍ ଚୟନ ହୋଇନାହିଁ';
	@override String get noFilesSelectedYet => 'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ଫାଇଲ୍ ଚୟନ ହୋଇନାହିଁ';
	@override String get ok => 'ଠିକ ଅଛି';
	@override String get osCopyMessage => 'OS ନାମ କ୍ଲିପବୋର୍ଡରେ କପି ହୋଇଛି';
	@override String get osLable => 'OS ନାମ';
	@override String get osTooltip => 'OS ନାମ କପି କରନ୍ତୁ';
	@override String get osVersionLabel => 'OS ସଂସ୍କରଣ';
	@override String get osVersionMsg => 'OS ସଂସ୍କରଣ କ୍ଲିପବୋର୍ଡରେ କପି ହୋଇଛି';
	@override String get osVersiontooltip => 'OS ସଂସ୍କରଣ କପି କରନ୍ତୁ';
	@override String get portLabel => 'ପୋର୍ଟ';
	@override String get portMessage => 'କ୍ଲିପବୋର୍ଡକୁ ପୋର୍ଟ କପି କରାଯାଇଛି';
	@override String get portTolltip => 'ପୋର୍ଟ କପି କରନ୍ତୁ';
	@override String get qrScan => 'QR ସ୍କାନ୍ କରନ୍ତୁ';
	@override String get qrscannotSupported => 'ଡେସ୍କଟପରେ QR ସ୍କାନର୍ ସମର୍ଥିତ ନୁହେଁ | ଦୟାକରି ମାନୁଆଲ ସଂଯୋଗ କରନ୍ତୁ |';
	@override String get receiveLbl => 'ଗ୍ରହଣ';
	@override String get report => 'ରିପୋର୍ଟ କରନ୍ତୁ';
	@override String get reportABug => 'ଏକ ତ୍ରୁଟି ଖବର କରନ୍ତୁ';
	@override String get reportDescription => 'ଯଦି ଆପଣ ବଗ୍ / ଇସୁ କିମ୍ବା ପରାମର୍ଶ ଖୋଜନ୍ତି, ଦୟାକରି github ଇସୁ ପାଇଁ ଏକ ରିପୋର୍ଟ ଫାଇଲ୍ କରନ୍ତୁ';
	@override String get rescan => 'ପୁନର୍ବାର ସ୍କାନ୍ କରନ୍ତୁ';
	@override String get scanningNetwork => 'ଆପଣଙ୍କର ନେଟୱର୍କରେ ଥିବା ସମସ୍ତ ଉପକରଣକୁ ସ୍କାନ କରୁଛି ';
	@override String get sendLbl => 'ପ୍ରେରଣ';
	@override String get sendStateServerStopped => 'ସର୍ଭର ବନ୍ଦ ହୋଇଗଲା';
	@override String get settingUpServer => 'ଆପଣଙ୍କର ଫାଇଲଗୁଡିକ ଅଂଶୀଦାର କରିବାକୁ ସର୍ଭର ସେଟ୍ ଅପ୍ କରନ୍ତୁ';
	@override String get settingsPage => 'ସେଟିଙ୍ଗ୍';
	@override String get shareInfoMessage => 'ଆପଣ ନିମ୍ନଲିଖିତ ସୂଚନା ଦ୍ୱାରା ସର୍ଭରକୁ ପ୍ରବେଶ କରିପାରିବେ ';
	@override String get shareOnWeb => 'ୱେବରେ ସେୟାର କରନ୍ତୁ ';
	@override String get shareWebMsg => 'ଆପଣ ସମସ୍ତ ଅଂଶୀଦାର ଫାଇଲଗୁଡିକୁ ଆକସେସ୍ କରିବାକୁ ଦୟାକରି ଏକ ବ୍ରାଉଜରରେ ନିମ୍ନ ଲିଙ୍କ୍ ପରିଦର୍ଶନ କରନ୍ତୁ';
	@override String get showFiles => 'ଫାଇଲଗୁଡିକ ଦେଖାନ୍ତୁ';
	@override String get stopSharing => 'ସେୟାର କରିବା ବନ୍ଦ କରନ୍ତୁ';
	@override String get stopSharingTitle => 'ଆପଣ ଅଂଶୀଦାର ବନ୍ଦ କରିବାକୁ ନିଶ୍ଚିତ କି?';
	@override String get switchTheme => 'ଥିମ୍ ପରିବର୍ତ୍ତନ କରନ୍ତୁ ';
	@override String get wifiWarning => 'ଦୟାକରି ନିଶ୍ଚିତ କରନ୍ତୁ ଯେ ଆପଣ ସମାନ ୱାଇଫାଇ ସହିତ ସଂଯୁକ୍ତ ଅଛନ୍ତି |';
	@override String get locale_ar => 'العربية';
	@override String get deviceIdentity => 'Device Identity';
	@override String get deviceNameLabel => 'Device Name';
	@override String get deviceNameHint => 'Set your device identifier';
	@override String get serverBehavior => 'Server Behavior';
	@override String get autoStartServer => 'Auto-Start Server';
	@override String get autoStartServerHint => 'Start the server as soon as files are selected';
	@override String get storageSection => 'Storage';
	@override String get downloadLocation => 'Download Location';
	@override String get systemDefault => 'System Default';
	@override String get appearanceSection => 'Appearance';
	@override String get themeMode => 'Theme Mode';
	@override String get themeAccent => 'Theme Accent';
	@override String get changeColor => 'Change Color';
	@override String get preferences => 'Preferences';
	@override String get editDeviceName => 'Edit Device Name';
	@override String get editDeviceNameHint => 'This name is visible to the other devices on your network.';
	@override String get save => 'Save';
	@override String get pickCustomColor => 'Pick a Custom Color';
	@override String get pickCustomColorHint => 'Select a color to generate your unique theme.';
	@override String selectedCount({required Object n}) => '${n} selected';
	@override String get clearHistory => 'Clear History';
	@override String get fileNotFound => 'File not found';
	@override String get retry => 'Retry';
	@override String get downloadAll => 'Download All';
	@override String get hostLabel => 'Host';
	@override String get goToSender => 'Go to sender';
	@override String get noDownloadsYet => 'No Downloads Yet';
	@override String get noDownloadsHint => 'Files you receive will appear here.';
	@override String get recentlyShared => 'Recently Shared';
	@override String get clearAll => 'Clear';
	@override String get thisSession => 'This session';
	@override String get transferLog => 'Transfer log';
	@override String get privacyTitle => 'Privacy';
	@override String get shortcutsTitle => 'Shortcuts';
	@override String get pushAction => 'Push';
	@override String get restartDiscovery => 'Restart Discovery';
	@override String get activeUploads => 'Active Uploads';
	@override String get nearbyRecipients => 'Nearby Recipients';
	@override String get discoveryError => 'Discovery Error';
	@override String get lookingForDevices => 'Looking for nearby devices...';
	@override String get startServer => 'Start Server';
	@override String get downloadAction => 'Download';
	@override String get openAction => 'Open';
	@override String pausedPercent({required Object percent}) => 'Paused ${percent}%';
	@override String get stitching => 'Stitching...';
	@override String get enterDeviceName => 'Enter device name';
	@override String get appSettings => 'App Settings';
	@override String fileSizeLabel({required Object size}) => 'size: ${size}';
	@override String get acceptConnection => 'Accept';
	@override String get rejectConnection => 'Reject';
	@override String get deviceNameCopied => 'Device name copied';
	@override String get tryAgain => 'Try again';
	@override String get tryAgainLater => 'Try again later.';
	@override String get confirmAction => 'Confirm';
	@override String get addFolder => 'Add folder';
	@override String get clipboard => 'Clipboard';
	@override String get readyKicker => 'READY · LOCAL NETWORK ONLY';
	@override String get serverManagement => 'Server Management';
	@override String get confirmReceiver => 'Confirm Receiver';
	@override String get confirmSender => 'Confirm Sender';
	@override String get tabInfo => 'Info';
	@override String get tabRemoteFiles => 'Remote Files';
	@override String get tabMyFiles => 'My Files';
	@override String get doneAction => 'Done';
	@override String filesSelected({required Object n}) => '${n} Files Selected';
	@override String totalSize({required Object size}) => 'Total Size: ${size}';
	@override String get connectionRequest => 'wants to connect with you';
	@override String get labelName => 'Name';
	@override String get labelIp => 'IP';
	@override String get labelPort => 'Port';
	@override String get labelOs => 'OS';
	@override String get labelVersion => 'Version';
	@override String get scanCodeSaved => 'Code Saved!';
	@override String get scanAlignHint => 'Align QR within frame';
	@override String get checkAgain => 'ପୁଣି ଯାଞ୍ଚ କରନ୍ତୁ';
	@override String get noLocalNetworkMessage => 'କୌଣସି ସ୍ଥାନୀୟ ନେଟୱାର୍କ ନାହିଁ। ଏହି ଡିଭାଇସ୍ ୱାଇ-ଫାଇ କିମ୍ବା ଲାନ୍‌ରେ ନାହିଁ, ତେଣୁ ଅନ୍ୟ କୌଣସି ଡିଭାଇସ୍ ଏହାକୁ ପାଇପାରିବ ନାହିଁ। ଅନ୍ୟ ଡିଭାଇସ୍ ସହିତ ସମାନ ନେଟୱାର୍କରେ ଯୋଡ଼ନ୍ତୁ।';
	@override String get noRequestsYet => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଅନୁରୋଧ ନାହିଁ।';
	@override String get addFilesToStartSharing => 'ଆପଣଙ୍କ ଜଗତ ଅଂଶୀଦାର କରିବା ପାଇଁ କିଛି ଫାଇଲ୍ ଯୋଡ଼ନ୍ତୁ!';
	@override String get backTooltip => 'ପଛକୁ';
	@override String get languageNotSupported => 'ଭାଷା ସମର୍ଥିତ ନୁହେଁ';
	@override String get errorTimeout => 'ସଂଯୋଗ ସମୟ ସମାପ୍ତ';
	@override String get errorServerUnreachable => 'ସର୍ଭର ସହିତ ସଂଯୋଗ କରିପାରିଲା ନାହିଁ। ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
	@override String get errorInternetReliability => 'ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗର ସ୍ଥିରତା ଯାଞ୍ଚ କରନ୍ତୁ।';
	@override String get errorCertificate => 'ଦୟାକରି ଆପଣଙ୍କ OS ଅପଡେଟ୍ କରନ୍ତୁ କିମ୍ବା ସାର୍ଟିଫିକେଟ୍ ଯୋଡ଼ନ୍ତୁ।';
	@override String get errorSomethingWrong => 'କିଛି ଭୁଲ୍ ହୋଇଗଲା। ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
	@override String get errorRequestCancelled => 'ଅନୁରୋଧ ବାତିଲ୍ ହୋଇଛି';
	@override String get errorCheckInternet => 'ଦୟାକରି ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗ ଯାଞ୍ଚ କରନ୍ତୁ।';
	@override String get splashTagline => 'ତତ୍କ୍ଷଣାତ୍ ସ୍ଥାନୀୟ ସେୟାରିଂ';
	@override String get splashInitial => 'ଆରମ୍ଭ ହେଉଛି...';
	@override String get splashStarting => 'Sharez ଆରମ୍ଭ ହେଉଛି...';
	@override String get splashPreparingStorage => 'ଷ୍ଟୋରେଜ୍ ପ୍ରସ୍ତୁତ ହେଉଛି...';
	@override String get splashApplyingSettings => 'ସେଟିଂସ୍ ପ୍ରୟୋଗ ହେଉଛି...';
	@override String get splashSecuringStorage => 'ଷ୍ଟୋରେଜ୍ ସୁରକ୍ଷିତ ହେଉଛି...';
	@override String get splashOpeningData => 'ଡାଟା ବକ୍ସ ଖୋଲୁଛି...';
	@override String get splashFinalizing => 'ସେଟଅପ୍ ସମାପ୍ତ ହେଉଛି...';
	@override String get splashDone => 'ପ୍ରସ୍ତୁତ';
	@override String get splashFailed => 'ଆରମ୍ଭ ବିଫଳ ହେଲା';
	@override String get traySendFiles => 'ଫାଇଲ୍ ପଠାନ୍ତୁ';
	@override String get trayReceiveFiles => 'ଫାଇଲ୍ ଗ୍ରହଣ କରନ୍ତୁ';
	@override String get trayDownloadHistory => 'ଡାଉନଲୋଡ୍ ଇତିହାସ';
	@override String get trayClose => 'Quvlox Share ବନ୍ଦ କରନ୍ତୁ';
	@override String get portalTitle => 'Quvlox Share - ପୋର୍ଟାଲ୍';
	@override String portalSharingNow({required Object device}) => '${device} ଅଂଶୀଦାର କରୁଛି';
	@override String get portalDeviceInfo => 'ଡିଭାଇସ୍ ସୂଚନା';
	@override String get portalAddress => 'ଠିକଣା';
	@override String get portalHostname => 'ହୋଷ୍ଟନାମ';
	@override String get portalSecureNote => 'ସୁରକ୍ଷିତ ପିଅର୍-ଟୁ-ପିଅର୍ ସେୟାରିଂ ସକ୍ରିୟ। ଫାଇଲ୍‌ଗୁଡ଼ିକ ସିଧାସଳଖ ଡିଭାଇସ୍‌ରୁ ଦିଆଯାଉଛି।';
}

/// The flat map containing all translations for locale <or>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsOr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'locale_en' => 'English',
			'locale_es' => 'Español',
			'locale_or' => 'Odia',
			'foundDevices' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('or'))(n, zero: 'No devices found', one: 'Found ${n} device', many: 'Found ${n} devices', other: 'Found ${n} devices', ), 
			'receiveShareFiles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('or'))(n, zero: 'Currently sharing no file', one: 'Currently sharing ${n} file', many: 'Currently sharing ${n} files', other: 'Currently sharing ${n} files', ), 
			'shareFiles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('or'))(n, zero: 'You are currently sharing no file', one: 'You are currently sharing ${n} file', many: 'You are currently sharing ${n} files', other: 'You are currently sharing ${n} files', ), 
			'actionDownloads' => 'ଡାଉନଲୋଡ୍',
			'actionSettings' => 'ଆପ୍ ସେଟିଂସମୂହ',
			'addFiles' => 'ଫାଇଲ୍ ଯୋଡନ୍ତୁ',
			'addMoreFiles' => 'ଅଧିକ ଫାଇଲ୍ ଯୋଡନ୍ତୁ',
			'addressCopiedMsg' => 'କ୍ଲିପବୋର୍ଡରେ ଠିକଣା କପି ହୋଇଛି',
			'appTitle' => 'Quvlox Share',
			'cancel' => 'ବାତିଲ୍ କରନ୍ତୁ',
			'changeLanguage' => 'ଭାଷା ପରିବର୍ତ୍ତନ କରନ୍ତୁ',
			'connect' => 'ସଂଯୋଗ କରନ୍ତୁ ',
			'copyAddressTooltip' => 'ଠିକଣା କପି କରନ୍ତୁ',
			'copyIpMessage' => 'IP କ୍ଲିପବୋର୍ଡରେ କପି ହୋଇଛି',
			'copyIpTooltip' => 'IP କପି କରନ୍ତୁ',
			'counterAppBarTitle' => 'Counter',
			'developedBy' => 'ଶ୍ରୀମାନ ଅର୍ଜୁନ ଙ୍କ ଦ୍ୱାରା ବିକଶିତ \n 💙 ରିଭରପୋଡ୍ ସହିତ ତିଆରି |',
			'dialogActionNo' => 'ନା',
			'dialogActionYes' => 'ହଁ',
			'downloads' => 'ଡାଉନଲୋଡ୍',
			'enterIp' => 'IP ପ୍ରବେଶ କରନ୍ତୁ ',
			'enterPort' => 'ପୋର୍ଟ ପ୍ରବେଶ କରନ୍ତୁ ',
			'ipLablel' => 'IP',
			'manuallyAdd' => 'ମାନୁଆଲ୍ ଯୋଗ କରନ୍ତୁ',
			'noDevicesinNetwork' => 'ନେଟୱାର୍କରେ ଡିଭାଇସ୍ କିଛି ନାହିଁ!',
			'noFileSelected' => 'କିଛି ଫାଇଲ୍ ଚୟନ ହୋଇନାହିଁ',
			'noFilesSelectedYet' => 'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ଫାଇଲ୍ ଚୟନ ହୋଇନାହିଁ',
			'ok' => 'ଠିକ ଅଛି',
			'osCopyMessage' => 'OS ନାମ କ୍ଲିପବୋର୍ଡରେ କପି ହୋଇଛି',
			'osLable' => 'OS ନାମ',
			'osTooltip' => 'OS ନାମ କପି କରନ୍ତୁ',
			'osVersionLabel' => 'OS ସଂସ୍କରଣ',
			'osVersionMsg' => 'OS ସଂସ୍କରଣ କ୍ଲିପବୋର୍ଡରେ କପି ହୋଇଛି',
			'osVersiontooltip' => 'OS ସଂସ୍କରଣ କପି କରନ୍ତୁ',
			'portLabel' => 'ପୋର୍ଟ',
			'portMessage' => 'କ୍ଲିପବୋର୍ଡକୁ ପୋର୍ଟ କପି କରାଯାଇଛି',
			'portTolltip' => 'ପୋର୍ଟ କପି କରନ୍ତୁ',
			'qrScan' => 'QR ସ୍କାନ୍ କରନ୍ତୁ',
			'qrscannotSupported' => 'ଡେସ୍କଟପରେ QR ସ୍କାନର୍ ସମର୍ଥିତ ନୁହେଁ | ଦୟାକରି ମାନୁଆଲ ସଂଯୋଗ କରନ୍ତୁ |',
			'receiveLbl' => 'ଗ୍ରହଣ',
			'report' => 'ରିପୋର୍ଟ କରନ୍ତୁ',
			'reportABug' => 'ଏକ ତ୍ରୁଟି ଖବର କରନ୍ତୁ',
			'reportDescription' => 'ଯଦି ଆପଣ ବଗ୍ / ଇସୁ କିମ୍ବା ପରାମର୍ଶ ଖୋଜନ୍ତି, ଦୟାକରି github ଇସୁ ପାଇଁ ଏକ ରିପୋର୍ଟ ଫାଇଲ୍ କରନ୍ତୁ',
			'rescan' => 'ପୁନର୍ବାର ସ୍କାନ୍ କରନ୍ତୁ',
			'scanningNetwork' => 'ଆପଣଙ୍କର ନେଟୱର୍କରେ ଥିବା ସମସ୍ତ ଉପକରଣକୁ ସ୍କାନ କରୁଛି ',
			'sendLbl' => 'ପ୍ରେରଣ',
			'sendStateServerStopped' => 'ସର୍ଭର ବନ୍ଦ ହୋଇଗଲା',
			'settingUpServer' => 'ଆପଣଙ୍କର ଫାଇଲଗୁଡିକ ଅଂଶୀଦାର କରିବାକୁ ସର୍ଭର ସେଟ୍ ଅପ୍ କରନ୍ତୁ',
			'settingsPage' => 'ସେଟିଙ୍ଗ୍',
			'shareInfoMessage' => 'ଆପଣ ନିମ୍ନଲିଖିତ ସୂଚନା ଦ୍ୱାରା ସର୍ଭରକୁ ପ୍ରବେଶ କରିପାରିବେ ',
			'shareOnWeb' => 'ୱେବରେ ସେୟାର କରନ୍ତୁ ',
			'shareWebMsg' => 'ଆପଣ ସମସ୍ତ ଅଂଶୀଦାର ଫାଇଲଗୁଡିକୁ ଆକସେସ୍ କରିବାକୁ ଦୟାକରି ଏକ ବ୍ରାଉଜରରେ ନିମ୍ନ ଲିଙ୍କ୍ ପରିଦର୍ଶନ କରନ୍ତୁ',
			'showFiles' => 'ଫାଇଲଗୁଡିକ ଦେଖାନ୍ତୁ',
			'stopSharing' => 'ସେୟାର କରିବା ବନ୍ଦ କରନ୍ତୁ',
			'stopSharingTitle' => 'ଆପଣ ଅଂଶୀଦାର ବନ୍ଦ କରିବାକୁ ନିଶ୍ଚିତ କି?',
			'switchTheme' => 'ଥିମ୍ ପରିବର୍ତ୍ତନ କରନ୍ତୁ ',
			'wifiWarning' => 'ଦୟାକରି ନିଶ୍ଚିତ କରନ୍ତୁ ଯେ ଆପଣ ସମାନ ୱାଇଫାଇ ସହିତ ସଂଯୁକ୍ତ ଅଛନ୍ତି |',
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
			'checkAgain' => 'ପୁଣି ଯାଞ୍ଚ କରନ୍ତୁ',
			'noLocalNetworkMessage' => 'କୌଣସି ସ୍ଥାନୀୟ ନେଟୱାର୍କ ନାହିଁ। ଏହି ଡିଭାଇସ୍ ୱାଇ-ଫାଇ କିମ୍ବା ଲାନ୍‌ରେ ନାହିଁ, ତେଣୁ ଅନ୍ୟ କୌଣସି ଡିଭାଇସ୍ ଏହାକୁ ପାଇପାରିବ ନାହିଁ। ଅନ୍ୟ ଡିଭାଇସ୍ ସହିତ ସମାନ ନେଟୱାର୍କରେ ଯୋଡ଼ନ୍ତୁ।',
			'noRequestsYet' => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଅନୁରୋଧ ନାହିଁ।',
			'addFilesToStartSharing' => 'ଆପଣଙ୍କ ଜଗତ ଅଂଶୀଦାର କରିବା ପାଇଁ କିଛି ଫାଇଲ୍ ଯୋଡ଼ନ୍ତୁ!',
			'backTooltip' => 'ପଛକୁ',
			'languageNotSupported' => 'ଭାଷା ସମର୍ଥିତ ନୁହେଁ',
			'errorTimeout' => 'ସଂଯୋଗ ସମୟ ସମାପ୍ତ',
			'errorServerUnreachable' => 'ସର୍ଭର ସହିତ ସଂଯୋଗ କରିପାରିଲା ନାହିଁ। ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।',
			'errorInternetReliability' => 'ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗର ସ୍ଥିରତା ଯାଞ୍ଚ କରନ୍ତୁ।',
			'errorCertificate' => 'ଦୟାକରି ଆପଣଙ୍କ OS ଅପଡେଟ୍ କରନ୍ତୁ କିମ୍ବା ସାର୍ଟିଫିକେଟ୍ ଯୋଡ଼ନ୍ତୁ।',
			'errorSomethingWrong' => 'କିଛି ଭୁଲ୍ ହୋଇଗଲା। ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।',
			'errorRequestCancelled' => 'ଅନୁରୋଧ ବାତିଲ୍ ହୋଇଛି',
			'errorCheckInternet' => 'ଦୟାକରି ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ସଂଯୋଗ ଯାଞ୍ଚ କରନ୍ତୁ।',
			'splashTagline' => 'ତତ୍କ୍ଷଣାତ୍ ସ୍ଥାନୀୟ ସେୟାରିଂ',
			'splashInitial' => 'ଆରମ୍ଭ ହେଉଛି...',
			'splashStarting' => 'Sharez ଆରମ୍ଭ ହେଉଛି...',
			'splashPreparingStorage' => 'ଷ୍ଟୋରେଜ୍ ପ୍ରସ୍ତୁତ ହେଉଛି...',
			'splashApplyingSettings' => 'ସେଟିଂସ୍ ପ୍ରୟୋଗ ହେଉଛି...',
			'splashSecuringStorage' => 'ଷ୍ଟୋରେଜ୍ ସୁରକ୍ଷିତ ହେଉଛି...',
			'splashOpeningData' => 'ଡାଟା ବକ୍ସ ଖୋଲୁଛି...',
			'splashFinalizing' => 'ସେଟଅପ୍ ସମାପ୍ତ ହେଉଛି...',
			'splashDone' => 'ପ୍ରସ୍ତୁତ',
			'splashFailed' => 'ଆରମ୍ଭ ବିଫଳ ହେଲା',
			'traySendFiles' => 'ଫାଇଲ୍ ପଠାନ୍ତୁ',
			'trayReceiveFiles' => 'ଫାଇଲ୍ ଗ୍ରହଣ କରନ୍ତୁ',
			'trayDownloadHistory' => 'ଡାଉନଲୋଡ୍ ଇତିହାସ',
			'trayClose' => 'Quvlox Share ବନ୍ଦ କରନ୍ତୁ',
			'portalTitle' => 'Quvlox Share - ପୋର୍ଟାଲ୍',
			'portalSharingNow' => ({required Object device}) => '${device} ଅଂଶୀଦାର କରୁଛି',
			'portalDeviceInfo' => 'ଡିଭାଇସ୍ ସୂଚନା',
			'portalAddress' => 'ଠିକଣା',
			'portalHostname' => 'ହୋଷ୍ଟନାମ',
			'portalSecureNote' => 'ସୁରକ୍ଷିତ ପିଅର୍-ଟୁ-ପିଅର୍ ସେୟାରିଂ ସକ୍ରିୟ। ଫାଇଲ୍‌ଗୁଡ଼ିକ ସିଧାସଳଖ ଡିଭାଇସ୍‌ରୁ ଦିଆଯାଉଛି।',
			_ => null,
		};
	}
}
