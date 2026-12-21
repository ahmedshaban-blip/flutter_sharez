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
class TranslationsAr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsAr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ar,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsAr _root = this; // ignore: unused_field

	@override 
	TranslationsAr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsAr(meta: meta ?? this.$meta);

	// Translations
	@override String get locale_en => 'English';
	@override String get locale_es => 'Español';
	@override String get locale_or => 'Odia';
	@override String get locale_ar => 'العربية';
	@override String foundDevices({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n,
		zero: 'مفيش أجهزة',
		one: 'لقيت جهاز واحد',
		many: 'لقيت ${n} أجهزة',
		other: 'لقيت ${n} جهاز',
	);
	@override String receiveShareFiles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n,
		zero: 'مش بيشارك أي ملف',
		one: 'بيشارك ملف واحد',
		many: 'بيشارك ${n} ملفات',
		other: 'بيشارك ${n} ملف',
	);
	@override String shareFiles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n,
		zero: 'مش بتشارك أي ملف',
		one: 'بتشارك ملف واحد',
		many: 'بتشارك ${n} ملفات',
		other: 'بتشارك ${n} ملف',
	);
	@override String get actionDownloads => 'التنزيلات';
	@override String get actionSettings => 'إعدادات التطبيق';
	@override String get addFiles => 'إضافة ملفات';
	@override String get addMoreFiles => 'إضافة ملفات أكتر';
	@override String get addressCopiedMsg => 'العنوان اتنسخ';
	@override String get appTitle => 'Quvlox Share';
	@override String get cancel => 'إلغاء';
	@override String get changeLanguage => 'تغيير اللغة';
	@override String get connect => 'اتصال';
	@override String get copyAddressTooltip => 'انسخ العنوان';
	@override String get copyIpMessage => 'الـ IP اتنسخ';
	@override String get copyIpTooltip => 'انسخ الـ IP';
	@override String get counterAppBarTitle => 'العداد';
	@override String get developedBy => 'اتعمل بواسطة Shreeman Arjun';
	@override String get dialogActionNo => 'لا';
	@override String get dialogActionYes => 'أيوه';
	@override String get downloads => 'التنزيلات';
	@override String get enterIp => 'اكتب الـ IP';
	@override String get enterPort => 'اكتب المنفذ';
	@override String get ipLablel => 'IP';
	@override String get manuallyAdd => 'إضافة يدوي';
	@override String get noDevicesinNetwork => 'مفيش أجهزة على الشبكة';
	@override String get noFileSelected => 'مفيش ملفات مختارة';
	@override String get noFilesSelectedYet => 'لسه مفيش ملفات مختارة';
	@override String get ok => 'تمام';
	@override String get osCopyMessage => 'اسم النظام اتنسخ';
	@override String get osLable => 'النظام';
	@override String get osTooltip => 'انسخ اسم النظام';
	@override String get osVersionLabel => 'إصدار النظام';
	@override String get osVersionMsg => 'إصدار النظام اتنسخ';
	@override String get osVersiontooltip => 'انسخ إصدار النظام';
	@override String get portLabel => 'المنفذ';
	@override String get portMessage => 'المنفذ اتنسخ';
	@override String get portTolltip => 'انسخ المنفذ';
	@override String get qrScan => 'مسح QR';
	@override String get qrscannotSupported => 'مسح الـ QR مش مدعوم على الكمبيوتر. اتصل يدويًا.';
	@override String get receiveLbl => 'استقبال';
	@override String get report => 'إبلاغ';
	@override String get reportABug => 'بلّغ عن مشكلة';
	@override String get reportDescription => 'لو لقيت مشكلة أو عندك اقتراح، اكتبه في issues على جيتهاب.';
	@override String get rescan => 'إعادة البحث';
	@override String get scanningNetwork => 'بندوّر على كل الأجهزة على شبكتك';
	@override String get sendLbl => 'مشاركة';
	@override String get sendStateServerStopped => 'السيرفر متوقف';
	@override String get settingUpServer => 'بنجهّز السيرفر لمشاركة ملفاتك';
	@override String get settingsPage => 'الإعدادات';
	@override String get shareInfoMessage => 'تقدر توصل للسيرفر من البيانات دي';
	@override String get shareOnWeb => 'شارك على الويب';
	@override String get shareWebMsg => 'افتح اللينك ده في المتصفح عشان توصل لكل الملفات اللي شاركتها';
	@override String get showFiles => 'اعرض الملفات';
	@override String get stopSharing => 'إيقاف المشاركة';
	@override String get stopSharingTitle => 'متأكد إنك عايز توقف المشاركة؟';
	@override String get switchTheme => 'غيّر الثيم';
	@override String get wifiWarning => 'اتأكد إنك متصل بنفس شبكة الواي فاي.';
	@override String get deviceIdentity => 'هوية الجهاز';
	@override String get deviceNameLabel => 'اسم الجهاز';
	@override String get deviceNameHint => 'حدّد اسم جهازك على الشبكة';
	@override String get serverBehavior => 'سلوك السيرفر';
	@override String get autoStartServer => 'تشغيل السيرفر تلقائيًا';
	@override String get autoStartServerHint => 'السيرفر يبدأ أول ما تختار الملفات';
	@override String get storageSection => 'التخزين';
	@override String get downloadLocation => 'مكان التنزيل';
	@override String get systemDefault => 'الافتراضي من النظام';
	@override String get appearanceSection => 'المظهر';
	@override String get themeMode => 'وضع المظهر';
	@override String get themeAccent => 'لون الواجهة';
	@override String get changeColor => 'غيّر اللون';
	@override String get preferences => 'التفضيلات';
	@override String get editDeviceName => 'تعديل اسم الجهاز';
	@override String get editDeviceNameHint => 'الاسم ده بيظهر للأجهزة التانية على شبكتك.';
	@override String get save => 'حفظ';
	@override String get pickCustomColor => 'اختار لون';
	@override String get pickCustomColorHint => 'اختار لون وهنعملك ثيم خاص بيه.';
	@override String selectedCount({required Object n}) => '${n} محدد';
	@override String get clearHistory => 'امسح السجل';
	@override String get fileNotFound => 'الملف مش موجود';
	@override String get retry => 'حاول تاني';
	@override String get downloadAll => 'نزّل الكل';
	@override String get hostLabel => 'الجهاز';
	@override String get goToSender => 'روح للمرسل';
	@override String get noDownloadsYet => 'مفيش تنزيلات لسه';
	@override String get noDownloadsHint => 'أي ملف تستلمه هيظهر هنا.';
	@override String get recentlyShared => 'اتشاركوا قريب';
	@override String get clearAll => 'امسح';
	@override String get thisSession => 'الجلسة دي';
	@override String get transferLog => 'سجل النقل';
	@override String get privacyTitle => 'الخصوصية';
	@override String get shortcutsTitle => 'الاختصارات';
	@override String get pushAction => 'ابعت';
	@override String get restartDiscovery => 'ابحث تاني';
	@override String get activeUploads => 'بيرفع دلوقتي';
	@override String get nearbyRecipients => 'أجهزة قريبة';
	@override String get discoveryError => 'مشكلة في البحث';
	@override String get lookingForDevices => 'بندوّر على أجهزة قريبة...';
	@override String get startServer => 'شغّل السيرفر';
	@override String get downloadAction => 'نزّل';
	@override String get openAction => 'افتح';
	@override String pausedPercent({required Object percent}) => 'متوقف ${percent}%';
	@override String get stitching => 'بنجمع الأجزاء...';
	@override String get enterDeviceName => 'اكتب اسم الجهاز';
	@override String get appSettings => 'إعدادات التطبيق';
	@override String fileSizeLabel({required Object size}) => 'الحجم: ${size}';
	@override String get acceptConnection => 'اقبل';
	@override String get rejectConnection => 'ارفض';
	@override String get deviceNameCopied => 'اسم الجهاز اتنسخ';
	@override String get tryAgain => 'حاول تاني';
	@override String get tryAgainLater => 'حاول تاني بعد شوية.';
	@override String get confirmAction => 'تأكيد';
	@override String get addFolder => 'إضافة مجلد';
	@override String get clipboard => 'الكليبورد';
	@override String get readyKicker => 'جاهز · الشبكة المحلية بس';
	@override String get serverManagement => 'إدارة السيرفر';
	@override String get confirmReceiver => 'تأكيد المستقبِل';
	@override String get confirmSender => 'تأكيد المُرسِل';
	@override String get tabInfo => 'البيانات';
	@override String get tabRemoteFiles => 'ملفات الطرف التاني';
	@override String get tabMyFiles => 'ملفاتي';
	@override String get doneAction => 'تمام';
	@override String filesSelected({required Object n}) => '${n} ملفات مختارة';
	@override String totalSize({required Object size}) => 'الحجم الكلي: ${size}';
	@override String get connectionRequest => 'عايز يتوصل معاك';
	@override String get labelName => 'الاسم';
	@override String get labelIp => 'الآي بي';
	@override String get labelPort => 'البورت';
	@override String get labelOs => 'النظام';
	@override String get labelVersion => 'الإصدار';
	@override String get scanCodeSaved => 'تم حفظ الكود!';
	@override String get scanAlignHint => 'حط الـ QR جوه الإطار';
	@override String get checkAgain => 'تحقق مرة أخرى';
	@override String get noLocalNetworkMessage => 'لا توجد شبكة محلية. هذا الجهاز غير متصل بواي فاي أو شبكة محلية، لذلك لا يستطيع أي جهاز آخر الوصول إليه. اتصل بنفس الشبكة التي عليها الجهاز الآخر.';
	@override String get noRequestsYet => 'لا توجد طلبات بعد.';
	@override String get addFilesToStartSharing => 'أضف بعض الملفات لتبدأ مشاركة عالمك!';
	@override String get backTooltip => 'رجوع';
	@override String get languageNotSupported => 'اللغة غير مدعومة';
	@override String get errorTimeout => 'انتهت مهلة الاتصال';
	@override String get errorServerUnreachable => 'تعذر الاتصال بالخادم. حاول مرة أخرى لاحقًا.';
	@override String get errorInternetReliability => 'تحقق من استقرار اتصال الإنترنت.';
	@override String get errorCertificate => 'حدّث نظام التشغيل أو أضف شهادة.';
	@override String get errorSomethingWrong => 'حدث خطأ ما. حاول مرة أخرى لاحقًا.';
	@override String get errorRequestCancelled => 'أُلغي الطلب';
	@override String get errorCheckInternet => 'تحقق من اتصال الإنترنت.';
	@override String get splashTagline => 'مشاركة محلية فورية';
	@override String get splashInitial => 'يبدأ...';
	@override String get splashStarting => 'Sharez يبدأ الآن...';
	@override String get splashPreparingStorage => 'تجهيز التخزين...';
	@override String get splashApplyingSettings => 'تطبيق الإعدادات...';
	@override String get splashSecuringStorage => 'تأمين التخزين...';
	@override String get splashOpeningData => 'فتح صندوق البيانات...';
	@override String get splashFinalizing => 'إنهاء الإعدادات...';
	@override String get splashDone => 'جاهز';
	@override String get splashFailed => 'فشل التشغيل';
	@override String get traySendFiles => 'إرسال ملفات';
	@override String get trayReceiveFiles => 'استقبال ملفات';
	@override String get trayDownloadHistory => 'سجل التنزيلات';
	@override String get trayClose => 'إغلاق Quvlox Share';
	@override String get portalTitle => 'Quvlox Share - البوابة';
	@override String portalSharingNow({required Object device}) => '${device} يشارك الآن';
	@override String get portalDeviceInfo => 'معلومات الجهاز';
	@override String get portalAddress => 'العنوان';
	@override String get portalHostname => 'اسم المضيف';
	@override String get portalSecureNote => 'المشاركة المباشرة بين الأجهزة مفعّلة. تُقدَّم الملفات من الجهاز نفسه.';
}

/// The flat map containing all translations for locale <ar>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsAr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'locale_en' => 'English',
			'locale_es' => 'Español',
			'locale_or' => 'Odia',
			'locale_ar' => 'العربية',
			'foundDevices' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n, zero: 'مفيش أجهزة', one: 'لقيت جهاز واحد', many: 'لقيت ${n} أجهزة', other: 'لقيت ${n} جهاز', ), 
			'receiveShareFiles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n, zero: 'مش بيشارك أي ملف', one: 'بيشارك ملف واحد', many: 'بيشارك ${n} ملفات', other: 'بيشارك ${n} ملف', ), 
			'shareFiles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(n, zero: 'مش بتشارك أي ملف', one: 'بتشارك ملف واحد', many: 'بتشارك ${n} ملفات', other: 'بتشارك ${n} ملف', ), 
			'actionDownloads' => 'التنزيلات',
			'actionSettings' => 'إعدادات التطبيق',
			'addFiles' => 'إضافة ملفات',
			'addMoreFiles' => 'إضافة ملفات أكتر',
			'addressCopiedMsg' => 'العنوان اتنسخ',
			'appTitle' => 'Quvlox Share',
			'cancel' => 'إلغاء',
			'changeLanguage' => 'تغيير اللغة',
			'connect' => 'اتصال',
			'copyAddressTooltip' => 'انسخ العنوان',
			'copyIpMessage' => 'الـ IP اتنسخ',
			'copyIpTooltip' => 'انسخ الـ IP',
			'counterAppBarTitle' => 'العداد',
			'developedBy' => 'اتعمل بواسطة Shreeman Arjun',
			'dialogActionNo' => 'لا',
			'dialogActionYes' => 'أيوه',
			'downloads' => 'التنزيلات',
			'enterIp' => 'اكتب الـ IP',
			'enterPort' => 'اكتب المنفذ',
			'ipLablel' => 'IP',
			'manuallyAdd' => 'إضافة يدوي',
			'noDevicesinNetwork' => 'مفيش أجهزة على الشبكة',
			'noFileSelected' => 'مفيش ملفات مختارة',
			'noFilesSelectedYet' => 'لسه مفيش ملفات مختارة',
			'ok' => 'تمام',
			'osCopyMessage' => 'اسم النظام اتنسخ',
			'osLable' => 'النظام',
			'osTooltip' => 'انسخ اسم النظام',
			'osVersionLabel' => 'إصدار النظام',
			'osVersionMsg' => 'إصدار النظام اتنسخ',
			'osVersiontooltip' => 'انسخ إصدار النظام',
			'portLabel' => 'المنفذ',
			'portMessage' => 'المنفذ اتنسخ',
			'portTolltip' => 'انسخ المنفذ',
			'qrScan' => 'مسح QR',
			'qrscannotSupported' => 'مسح الـ QR مش مدعوم على الكمبيوتر. اتصل يدويًا.',
			'receiveLbl' => 'استقبال',
			'report' => 'إبلاغ',
			'reportABug' => 'بلّغ عن مشكلة',
			'reportDescription' => 'لو لقيت مشكلة أو عندك اقتراح، اكتبه في issues على جيتهاب.',
			'rescan' => 'إعادة البحث',
			'scanningNetwork' => 'بندوّر على كل الأجهزة على شبكتك',
			'sendLbl' => 'مشاركة',
			'sendStateServerStopped' => 'السيرفر متوقف',
			'settingUpServer' => 'بنجهّز السيرفر لمشاركة ملفاتك',
			'settingsPage' => 'الإعدادات',
			'shareInfoMessage' => 'تقدر توصل للسيرفر من البيانات دي',
			'shareOnWeb' => 'شارك على الويب',
			'shareWebMsg' => 'افتح اللينك ده في المتصفح عشان توصل لكل الملفات اللي شاركتها',
			'showFiles' => 'اعرض الملفات',
			'stopSharing' => 'إيقاف المشاركة',
			'stopSharingTitle' => 'متأكد إنك عايز توقف المشاركة؟',
			'switchTheme' => 'غيّر الثيم',
			'wifiWarning' => 'اتأكد إنك متصل بنفس شبكة الواي فاي.',
			'deviceIdentity' => 'هوية الجهاز',
			'deviceNameLabel' => 'اسم الجهاز',
			'deviceNameHint' => 'حدّد اسم جهازك على الشبكة',
			'serverBehavior' => 'سلوك السيرفر',
			'autoStartServer' => 'تشغيل السيرفر تلقائيًا',
			'autoStartServerHint' => 'السيرفر يبدأ أول ما تختار الملفات',
			'storageSection' => 'التخزين',
			'downloadLocation' => 'مكان التنزيل',
			'systemDefault' => 'الافتراضي من النظام',
			'appearanceSection' => 'المظهر',
			'themeMode' => 'وضع المظهر',
			'themeAccent' => 'لون الواجهة',
			'changeColor' => 'غيّر اللون',
			'preferences' => 'التفضيلات',
			'editDeviceName' => 'تعديل اسم الجهاز',
			'editDeviceNameHint' => 'الاسم ده بيظهر للأجهزة التانية على شبكتك.',
			'save' => 'حفظ',
			'pickCustomColor' => 'اختار لون',
			'pickCustomColorHint' => 'اختار لون وهنعملك ثيم خاص بيه.',
			'selectedCount' => ({required Object n}) => '${n} محدد',
			'clearHistory' => 'امسح السجل',
			'fileNotFound' => 'الملف مش موجود',
			'retry' => 'حاول تاني',
			'downloadAll' => 'نزّل الكل',
			'hostLabel' => 'الجهاز',
			'goToSender' => 'روح للمرسل',
			'noDownloadsYet' => 'مفيش تنزيلات لسه',
			'noDownloadsHint' => 'أي ملف تستلمه هيظهر هنا.',
			'recentlyShared' => 'اتشاركوا قريب',
			'clearAll' => 'امسح',
			'thisSession' => 'الجلسة دي',
			'transferLog' => 'سجل النقل',
			'privacyTitle' => 'الخصوصية',
			'shortcutsTitle' => 'الاختصارات',
			'pushAction' => 'ابعت',
			'restartDiscovery' => 'ابحث تاني',
			'activeUploads' => 'بيرفع دلوقتي',
			'nearbyRecipients' => 'أجهزة قريبة',
			'discoveryError' => 'مشكلة في البحث',
			'lookingForDevices' => 'بندوّر على أجهزة قريبة...',
			'startServer' => 'شغّل السيرفر',
			'downloadAction' => 'نزّل',
			'openAction' => 'افتح',
			'pausedPercent' => ({required Object percent}) => 'متوقف ${percent}%',
			'stitching' => 'بنجمع الأجزاء...',
			'enterDeviceName' => 'اكتب اسم الجهاز',
			'appSettings' => 'إعدادات التطبيق',
			'fileSizeLabel' => ({required Object size}) => 'الحجم: ${size}',
			'acceptConnection' => 'اقبل',
			'rejectConnection' => 'ارفض',
			'deviceNameCopied' => 'اسم الجهاز اتنسخ',
			'tryAgain' => 'حاول تاني',
			'tryAgainLater' => 'حاول تاني بعد شوية.',
			'confirmAction' => 'تأكيد',
			'addFolder' => 'إضافة مجلد',
			'clipboard' => 'الكليبورد',
			'readyKicker' => 'جاهز · الشبكة المحلية بس',
			'serverManagement' => 'إدارة السيرفر',
			'confirmReceiver' => 'تأكيد المستقبِل',
			'confirmSender' => 'تأكيد المُرسِل',
			'tabInfo' => 'البيانات',
			'tabRemoteFiles' => 'ملفات الطرف التاني',
			'tabMyFiles' => 'ملفاتي',
			'doneAction' => 'تمام',
			'filesSelected' => ({required Object n}) => '${n} ملفات مختارة',
			'totalSize' => ({required Object size}) => 'الحجم الكلي: ${size}',
			'connectionRequest' => 'عايز يتوصل معاك',
			'labelName' => 'الاسم',
			'labelIp' => 'الآي بي',
			'labelPort' => 'البورت',
			'labelOs' => 'النظام',
			'labelVersion' => 'الإصدار',
			'scanCodeSaved' => 'تم حفظ الكود!',
			'scanAlignHint' => 'حط الـ QR جوه الإطار',
			'checkAgain' => 'تحقق مرة أخرى',
			'noLocalNetworkMessage' => 'لا توجد شبكة محلية. هذا الجهاز غير متصل بواي فاي أو شبكة محلية، لذلك لا يستطيع أي جهاز آخر الوصول إليه. اتصل بنفس الشبكة التي عليها الجهاز الآخر.',
			'noRequestsYet' => 'لا توجد طلبات بعد.',
			'addFilesToStartSharing' => 'أضف بعض الملفات لتبدأ مشاركة عالمك!',
			'backTooltip' => 'رجوع',
			'languageNotSupported' => 'اللغة غير مدعومة',
			'errorTimeout' => 'انتهت مهلة الاتصال',
			'errorServerUnreachable' => 'تعذر الاتصال بالخادم. حاول مرة أخرى لاحقًا.',
			'errorInternetReliability' => 'تحقق من استقرار اتصال الإنترنت.',
			'errorCertificate' => 'حدّث نظام التشغيل أو أضف شهادة.',
			'errorSomethingWrong' => 'حدث خطأ ما. حاول مرة أخرى لاحقًا.',
			'errorRequestCancelled' => 'أُلغي الطلب',
			'errorCheckInternet' => 'تحقق من اتصال الإنترنت.',
			'splashTagline' => 'مشاركة محلية فورية',
			'splashInitial' => 'يبدأ...',
			'splashStarting' => 'Sharez يبدأ الآن...',
			'splashPreparingStorage' => 'تجهيز التخزين...',
			'splashApplyingSettings' => 'تطبيق الإعدادات...',
			'splashSecuringStorage' => 'تأمين التخزين...',
			'splashOpeningData' => 'فتح صندوق البيانات...',
			'splashFinalizing' => 'إنهاء الإعدادات...',
			'splashDone' => 'جاهز',
			'splashFailed' => 'فشل التشغيل',
			'traySendFiles' => 'إرسال ملفات',
			'trayReceiveFiles' => 'استقبال ملفات',
			'trayDownloadHistory' => 'سجل التنزيلات',
			'trayClose' => 'إغلاق Quvlox Share',
			'portalTitle' => 'Quvlox Share - البوابة',
			'portalSharingNow' => ({required Object device}) => '${device} يشارك الآن',
			'portalDeviceInfo' => 'معلومات الجهاز',
			'portalAddress' => 'العنوان',
			'portalHostname' => 'اسم المضيف',
			'portalSecureNote' => 'المشاركة المباشرة بين الأجهزة مفعّلة. تُقدَّم الملفات من الجهاز نفسه.',
			_ => null,
		};
	}
}
