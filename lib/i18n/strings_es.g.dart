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
class TranslationsEs with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override String get locale_en => 'English';
	@override String get locale_es => 'Español';
	@override String get locale_or => 'Odia';
	@override String foundDevices({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		zero: 'No devices found',
		one: 'Found ${n} device',
		many: 'Found ${n} devices',
		other: 'Found ${n} devices',
	);
	@override String receiveShareFiles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		zero: 'Currently sharing no file',
		one: 'Currently sharing ${n} file',
		many: 'Currently sharing ${n} files',
		other: 'Currently sharing ${n} files',
	);
	@override String shareFiles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		zero: 'You are currently sharing no file',
		one: 'You are currently sharing ${n} file',
		many: 'You are currently sharing ${n} files',
		other: 'You are currently sharing ${n} files',
	);
	@override String get actionDownloads => 'Descargas';
	@override String get actionSettings => 'Ajustes de Aplicacion';
	@override String get addFiles => 'Agregar archivos';
	@override String get addMoreFiles => 'Agrega mas archivos';
	@override String get addressCopiedMsg => 'Dirección copiada al portapapeles';
	@override String get appTitle => 'Quvlox Share';
	@override String get cancel => 'Cancelar';
	@override String get changeLanguage => 'Cambiar idioma';
	@override String get connect => 'Conectar';
	@override String get copyAddressTooltip => 'Dirección de copia';
	@override String get copyIpMessage => 'IP copiado al portapapeles';
	@override String get copyIpTooltip => 'Copiar IP';
	@override String get counterAppBarTitle => 'Contador';
	@override String get developedBy => 'Desarrollado por Shreeman Arjun \nHecho con 💙 Riverpod.';
	@override String get dialogActionNo => 'no';
	@override String get dialogActionYes => 'Sí';
	@override String get downloads => 'Descargas';
	@override String get enterIp => 'Ingrese IP';
	@override String get enterPort => 'Ingresar puerto';
	@override String get ipLablel => 'ip';
	@override String get manuallyAdd => 'Agregar manualmente';
	@override String get noDevicesinNetwork => '¡No hay ningún dispositivo en la red!';
	@override String get noFileSelected => 'No hay archivos seleccionados';
	@override String get noFilesSelectedYet => 'No hay archivos seleccionados todavía';
	@override String get ok => 'Bueno';
	@override String get osCopyMessage => 'Nombre del sistema operativo copiado al portapapeles';
	@override String get osLable => 'Nombre del sistema operativo';
	@override String get osTooltip => 'Copiar el nombre del sistema operativo';
	@override String get osVersionLabel => 'Versión del sistema operativo';
	@override String get osVersionMsg => 'Versión del sistema operativo copiado al portapapeles';
	@override String get osVersiontooltip => 'Copiar versión del sistema operativo';
	@override String get portLabel => 'Puerto';
	@override String get portMessage => 'Puerto copiado al portapapeles';
	@override String get portTolltip => 'Puerto de copia';
	@override String get qrScan => 'Escaneo QR';
	@override String get qrscannotSupported => 'El escáner QR no es compatible con el escritorio. Conéctese manualmente.';
	@override String get receiveLbl => 'Recibir';
	@override String get report => 'Reporte';
	@override String get reportABug => 'Reportar un error';
	@override String get reportDescription => 'Si encuentra algún error/problema/sugerencia, presente un informe a github issues.';
	@override String get rescan => 'Volver a escanear';
	@override String get scanningNetwork => 'Escaneando todos los dispositivos en su red';
	@override String get sendLbl => 'Enviar';
	@override String get sendStateServerStopped => 'Servidor se detuvo';
	@override String get settingUpServer => 'Configuración del servidor para compartir sus archivos';
	@override String get settingsPage => 'Configuración';
	@override String get shareInfoMessage => 'Puede acceder al servidor siguiendo la información';
	@override String get shareOnWeb => 'Compartir en la web';
	@override String get shareWebMsg => 'Visite el siguiente enlace en un navegador para acceder a todos los archivos que compartió';
	@override String get showFiles => 'Mostrar archivos';
	@override String get stopSharing => 'Deja de compartir';
	@override String get stopSharingTitle => '¿Estás seguro de dejar de compartir?';
	@override String get switchTheme => 'Cambiar tema';
	@override String get wifiWarning => 'Asegúrese de haber conectado al mismo wifi.';
	@override String get locale_ar => 'العربية';
	@override String get deviceIdentity => 'Identidad del dispositivo';
	@override String get deviceNameLabel => 'Nombre del dispositivo';
	@override String get deviceNameHint => 'Define el identificador de tu dispositivo';
	@override String get serverBehavior => 'Comportamiento del servidor';
	@override String get autoStartServer => 'Iniciar el servidor automáticamente';
	@override String get autoStartServerHint => 'El servidor arranca en cuanto eliges archivos';
	@override String get storageSection => 'Almacenamiento';
	@override String get downloadLocation => 'Ubicación de descargas';
	@override String get systemDefault => 'Predeterminado del sistema';
	@override String get appearanceSection => 'Apariencia';
	@override String get themeMode => 'Modo del tema';
	@override String get themeAccent => 'Color del tema';
	@override String get changeColor => 'Cambiar color';
	@override String get preferences => 'Preferencias';
	@override String get editDeviceName => 'Editar el nombre del dispositivo';
	@override String get editDeviceNameHint => 'Este nombre lo ven los demás dispositivos de tu red.';
	@override String get save => 'Guardar';
	@override String get pickCustomColor => 'Elige un color propio';
	@override String get pickCustomColorHint => 'Elige un color para generar tu tema.';
	@override String selectedCount({required Object n}) => '${n} seleccionados';
	@override String get clearHistory => 'Borrar el historial';
	@override String get fileNotFound => 'No se encontró el archivo';
	@override String get retry => 'Reintentar';
	@override String get downloadAll => 'Descargar todo';
	@override String get hostLabel => 'Equipo';
	@override String get goToSender => 'Ir al emisor';
	@override String get noDownloadsYet => 'Aún no hay descargas';
	@override String get noDownloadsHint => 'Los archivos que recibas aparecerán aquí.';
	@override String get recentlyShared => 'Compartido recientemente';
	@override String get clearAll => 'Borrar';
	@override String get thisSession => 'Esta sesión';
	@override String get transferLog => 'Registro de transferencias';
	@override String get privacyTitle => 'Privacidad';
	@override String get shortcutsTitle => 'Atajos';
	@override String get pushAction => 'Enviar';
	@override String get restartDiscovery => 'Reiniciar búsqueda';
	@override String get activeUploads => 'Subidas activas';
	@override String get nearbyRecipients => 'Receptores cercanos';
	@override String get discoveryError => 'Error de búsqueda';
	@override String get lookingForDevices => 'Buscando dispositivos cercanos...';
	@override String get startServer => 'Iniciar el servidor';
	@override String get downloadAction => 'Descargar';
	@override String get openAction => 'Abrir';
	@override String pausedPercent({required Object percent}) => 'En pausa ${percent}%';
	@override String get stitching => 'Uniendo...';
	@override String get enterDeviceName => 'Escribe el nombre del dispositivo';
	@override String get appSettings => 'Ajustes de la app';
	@override String fileSizeLabel({required Object size}) => 'tamaño: ${size}';
	@override String get acceptConnection => 'Aceptar';
	@override String get rejectConnection => 'Rechazar';
	@override String get deviceNameCopied => 'Nombre del dispositivo copiado';
	@override String get tryAgain => 'Reintentar';
	@override String get tryAgainLater => 'Vuelve a intentarlo más tarde.';
	@override String get confirmAction => 'Confirmar';
	@override String get addFolder => 'Añadir carpeta';
	@override String get clipboard => 'Portapapeles';
	@override String get readyKicker => 'LISTO · SOLO RED LOCAL';
	@override String get serverManagement => 'Gestión del servidor';
	@override String get confirmReceiver => 'Confirmar receptor';
	@override String get confirmSender => 'Confirmar emisor';
	@override String get tabInfo => 'Info';
	@override String get tabRemoteFiles => 'Archivos remotos';
	@override String get tabMyFiles => 'Mis archivos';
	@override String get doneAction => 'Listo';
	@override String filesSelected({required Object n}) => '${n} archivos seleccionados';
	@override String totalSize({required Object size}) => 'Tamaño total: ${size}';
	@override String get connectionRequest => 'quiere conectarse contigo';
	@override String get labelName => 'Nombre';
	@override String get labelIp => 'IP';
	@override String get labelPort => 'Puerto';
	@override String get labelOs => 'Sistema';
	@override String get labelVersion => 'Versión';
	@override String get scanCodeSaved => '¡Código guardado!';
	@override String get scanAlignHint => 'Alinea el QR dentro del marco';
	@override String get checkAgain => 'Comprobar de nuevo';
	@override String get noLocalNetworkMessage => 'No hay red local. Este dispositivo no está en una red Wi-Fi ni LAN, así que ningún otro dispositivo puede alcanzarlo. Conéctate a la misma red que el otro dispositivo.';
	@override String get noRequestsYet => 'Aún no hay solicitudes.';
	@override String get addFilesToStartSharing => '¡Añade archivos para empezar a compartir tu mundo!';
	@override String get backTooltip => 'Atrás';
	@override String get languageNotSupported => 'Idioma no compatible';
	@override String get errorTimeout => 'Tiempo de conexión agotado';
	@override String get errorServerUnreachable => 'No se puede conectar al servidor. Inténtalo de nuevo más tarde.';
	@override String get errorInternetReliability => 'Comprueba la estabilidad de tu conexión a internet.';
	@override String get errorCertificate => 'Actualiza tu sistema o añade un certificado.';
	@override String get errorSomethingWrong => 'Algo salió mal. Inténtalo de nuevo más tarde.';
	@override String get errorRequestCancelled => 'Solicitud cancelada';
	@override String get errorCheckInternet => 'Comprueba tu conexión a internet.';
	@override String get splashTagline => 'Compartir local al instante';
	@override String get splashInitial => 'Iniciando...';
	@override String get splashStarting => 'Sharez se está iniciando...';
	@override String get splashPreparingStorage => 'Preparando el almacenamiento...';
	@override String get splashApplyingSettings => 'Aplicando ajustes...';
	@override String get splashSecuringStorage => 'Protegiendo el almacenamiento...';
	@override String get splashOpeningData => 'Abriendo el almacén de datos...';
	@override String get splashFinalizing => 'Finalizando la configuración...';
	@override String get splashDone => 'Listo';
	@override String get splashFailed => 'Error al iniciar';
	@override String get traySendFiles => 'Enviar archivos';
	@override String get trayReceiveFiles => 'Recibir archivos';
	@override String get trayDownloadHistory => 'Historial de descargas';
	@override String get trayClose => 'Cerrar Quvlox Share';
	@override String get portalTitle => 'Quvlox Share - Portal';
	@override String portalSharingNow({required Object device}) => '${device} está compartiendo';
	@override String get portalDeviceInfo => 'Información del dispositivo';
	@override String get portalAddress => 'Dirección';
	@override String get portalHostname => 'Nombre de host';
	@override String get portalSecureNote => 'Compartir entre pares seguro activado. Los archivos se sirven directamente desde el dispositivo.';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'locale_en' => 'English',
			'locale_es' => 'Español',
			'locale_or' => 'Odia',
			'foundDevices' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, zero: 'No devices found', one: 'Found ${n} device', many: 'Found ${n} devices', other: 'Found ${n} devices', ), 
			'receiveShareFiles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, zero: 'Currently sharing no file', one: 'Currently sharing ${n} file', many: 'Currently sharing ${n} files', other: 'Currently sharing ${n} files', ), 
			'shareFiles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, zero: 'You are currently sharing no file', one: 'You are currently sharing ${n} file', many: 'You are currently sharing ${n} files', other: 'You are currently sharing ${n} files', ), 
			'actionDownloads' => 'Descargas',
			'actionSettings' => 'Ajustes de Aplicacion',
			'addFiles' => 'Agregar archivos',
			'addMoreFiles' => 'Agrega mas archivos',
			'addressCopiedMsg' => 'Dirección copiada al portapapeles',
			'appTitle' => 'Quvlox Share',
			'cancel' => 'Cancelar',
			'changeLanguage' => 'Cambiar idioma',
			'connect' => 'Conectar',
			'copyAddressTooltip' => 'Dirección de copia',
			'copyIpMessage' => 'IP copiado al portapapeles',
			'copyIpTooltip' => 'Copiar IP',
			'counterAppBarTitle' => 'Contador',
			'developedBy' => 'Desarrollado por Shreeman Arjun \nHecho con 💙 Riverpod.',
			'dialogActionNo' => 'no',
			'dialogActionYes' => 'Sí',
			'downloads' => 'Descargas',
			'enterIp' => 'Ingrese IP',
			'enterPort' => 'Ingresar puerto',
			'ipLablel' => 'ip',
			'manuallyAdd' => 'Agregar manualmente',
			'noDevicesinNetwork' => '¡No hay ningún dispositivo en la red!',
			'noFileSelected' => 'No hay archivos seleccionados',
			'noFilesSelectedYet' => 'No hay archivos seleccionados todavía',
			'ok' => 'Bueno',
			'osCopyMessage' => 'Nombre del sistema operativo copiado al portapapeles',
			'osLable' => 'Nombre del sistema operativo',
			'osTooltip' => 'Copiar el nombre del sistema operativo',
			'osVersionLabel' => 'Versión del sistema operativo',
			'osVersionMsg' => 'Versión del sistema operativo copiado al portapapeles',
			'osVersiontooltip' => 'Copiar versión del sistema operativo',
			'portLabel' => 'Puerto',
			'portMessage' => 'Puerto copiado al portapapeles',
			'portTolltip' => 'Puerto de copia',
			'qrScan' => 'Escaneo QR',
			'qrscannotSupported' => 'El escáner QR no es compatible con el escritorio. Conéctese manualmente.',
			'receiveLbl' => 'Recibir',
			'report' => 'Reporte',
			'reportABug' => 'Reportar un error',
			'reportDescription' => 'Si encuentra algún error/problema/sugerencia, presente un informe a github issues.',
			'rescan' => 'Volver a escanear',
			'scanningNetwork' => 'Escaneando todos los dispositivos en su red',
			'sendLbl' => 'Enviar',
			'sendStateServerStopped' => 'Servidor se detuvo',
			'settingUpServer' => 'Configuración del servidor para compartir sus archivos',
			'settingsPage' => 'Configuración',
			'shareInfoMessage' => 'Puede acceder al servidor siguiendo la información',
			'shareOnWeb' => 'Compartir en la web',
			'shareWebMsg' => 'Visite el siguiente enlace en un navegador para acceder a todos los archivos que compartió',
			'showFiles' => 'Mostrar archivos',
			'stopSharing' => 'Deja de compartir',
			'stopSharingTitle' => '¿Estás seguro de dejar de compartir?',
			'switchTheme' => 'Cambiar tema',
			'wifiWarning' => 'Asegúrese de haber conectado al mismo wifi.',
			'locale_ar' => 'العربية',
			'deviceIdentity' => 'Identidad del dispositivo',
			'deviceNameLabel' => 'Nombre del dispositivo',
			'deviceNameHint' => 'Define el identificador de tu dispositivo',
			'serverBehavior' => 'Comportamiento del servidor',
			'autoStartServer' => 'Iniciar el servidor automáticamente',
			'autoStartServerHint' => 'El servidor arranca en cuanto eliges archivos',
			'storageSection' => 'Almacenamiento',
			'downloadLocation' => 'Ubicación de descargas',
			'systemDefault' => 'Predeterminado del sistema',
			'appearanceSection' => 'Apariencia',
			'themeMode' => 'Modo del tema',
			'themeAccent' => 'Color del tema',
			'changeColor' => 'Cambiar color',
			'preferences' => 'Preferencias',
			'editDeviceName' => 'Editar el nombre del dispositivo',
			'editDeviceNameHint' => 'Este nombre lo ven los demás dispositivos de tu red.',
			'save' => 'Guardar',
			'pickCustomColor' => 'Elige un color propio',
			'pickCustomColorHint' => 'Elige un color para generar tu tema.',
			'selectedCount' => ({required Object n}) => '${n} seleccionados',
			'clearHistory' => 'Borrar el historial',
			'fileNotFound' => 'No se encontró el archivo',
			'retry' => 'Reintentar',
			'downloadAll' => 'Descargar todo',
			'hostLabel' => 'Equipo',
			'goToSender' => 'Ir al emisor',
			'noDownloadsYet' => 'Aún no hay descargas',
			'noDownloadsHint' => 'Los archivos que recibas aparecerán aquí.',
			'recentlyShared' => 'Compartido recientemente',
			'clearAll' => 'Borrar',
			'thisSession' => 'Esta sesión',
			'transferLog' => 'Registro de transferencias',
			'privacyTitle' => 'Privacidad',
			'shortcutsTitle' => 'Atajos',
			'pushAction' => 'Enviar',
			'restartDiscovery' => 'Reiniciar búsqueda',
			'activeUploads' => 'Subidas activas',
			'nearbyRecipients' => 'Receptores cercanos',
			'discoveryError' => 'Error de búsqueda',
			'lookingForDevices' => 'Buscando dispositivos cercanos...',
			'startServer' => 'Iniciar el servidor',
			'downloadAction' => 'Descargar',
			'openAction' => 'Abrir',
			'pausedPercent' => ({required Object percent}) => 'En pausa ${percent}%',
			'stitching' => 'Uniendo...',
			'enterDeviceName' => 'Escribe el nombre del dispositivo',
			'appSettings' => 'Ajustes de la app',
			'fileSizeLabel' => ({required Object size}) => 'tamaño: ${size}',
			'acceptConnection' => 'Aceptar',
			'rejectConnection' => 'Rechazar',
			'deviceNameCopied' => 'Nombre del dispositivo copiado',
			'tryAgain' => 'Reintentar',
			'tryAgainLater' => 'Vuelve a intentarlo más tarde.',
			'confirmAction' => 'Confirmar',
			'addFolder' => 'Añadir carpeta',
			'clipboard' => 'Portapapeles',
			'readyKicker' => 'LISTO · SOLO RED LOCAL',
			'serverManagement' => 'Gestión del servidor',
			'confirmReceiver' => 'Confirmar receptor',
			'confirmSender' => 'Confirmar emisor',
			'tabInfo' => 'Info',
			'tabRemoteFiles' => 'Archivos remotos',
			'tabMyFiles' => 'Mis archivos',
			'doneAction' => 'Listo',
			'filesSelected' => ({required Object n}) => '${n} archivos seleccionados',
			'totalSize' => ({required Object size}) => 'Tamaño total: ${size}',
			'connectionRequest' => 'quiere conectarse contigo',
			'labelName' => 'Nombre',
			'labelIp' => 'IP',
			'labelPort' => 'Puerto',
			'labelOs' => 'Sistema',
			'labelVersion' => 'Versión',
			'scanCodeSaved' => '¡Código guardado!',
			'scanAlignHint' => 'Alinea el QR dentro del marco',
			'checkAgain' => 'Comprobar de nuevo',
			'noLocalNetworkMessage' => 'No hay red local. Este dispositivo no está en una red Wi-Fi ni LAN, así que ningún otro dispositivo puede alcanzarlo. Conéctate a la misma red que el otro dispositivo.',
			'noRequestsYet' => 'Aún no hay solicitudes.',
			'addFilesToStartSharing' => '¡Añade archivos para empezar a compartir tu mundo!',
			'backTooltip' => 'Atrás',
			'languageNotSupported' => 'Idioma no compatible',
			'errorTimeout' => 'Tiempo de conexión agotado',
			'errorServerUnreachable' => 'No se puede conectar al servidor. Inténtalo de nuevo más tarde.',
			'errorInternetReliability' => 'Comprueba la estabilidad de tu conexión a internet.',
			'errorCertificate' => 'Actualiza tu sistema o añade un certificado.',
			'errorSomethingWrong' => 'Algo salió mal. Inténtalo de nuevo más tarde.',
			'errorRequestCancelled' => 'Solicitud cancelada',
			'errorCheckInternet' => 'Comprueba tu conexión a internet.',
			'splashTagline' => 'Compartir local al instante',
			'splashInitial' => 'Iniciando...',
			'splashStarting' => 'Sharez se está iniciando...',
			'splashPreparingStorage' => 'Preparando el almacenamiento...',
			'splashApplyingSettings' => 'Aplicando ajustes...',
			'splashSecuringStorage' => 'Protegiendo el almacenamiento...',
			'splashOpeningData' => 'Abriendo el almacén de datos...',
			'splashFinalizing' => 'Finalizando la configuración...',
			'splashDone' => 'Listo',
			'splashFailed' => 'Error al iniciar',
			'traySendFiles' => 'Enviar archivos',
			'trayReceiveFiles' => 'Recibir archivos',
			'trayDownloadHistory' => 'Historial de descargas',
			'trayClose' => 'Cerrar Quvlox Share',
			'portalTitle' => 'Quvlox Share - Portal',
			'portalSharingNow' => ({required Object device}) => '${device} está compartiendo',
			'portalDeviceInfo' => 'Información del dispositivo',
			'portalAddress' => 'Dirección',
			'portalHostname' => 'Nombre de host',
			'portalSecureNote' => 'Compartir entre pares seguro activado. Los archivos se sirven directamente desde el dispositivo.',
			_ => null,
		};
	}
}
