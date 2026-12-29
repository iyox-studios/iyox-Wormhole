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
class TranslationsDe extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsDe({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.de,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <de>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsDe _root = this; // ignore: unused_field

	@override 
	TranslationsDe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsDe(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$de common = _Translations$common$de._(_root);
	@override late final _Translations$pages$de pages = _Translations$pages$de._(_root);
}

// Path: common
class _Translations$common$de extends Translations$common$en {
	_Translations$common$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$common$page_titles$de page_titles = _Translations$common$page_titles$de._(_root);
	@override late final _Translations$common$navbar$de navbar = _Translations$common$navbar$de._(_root);
	@override String get generic_error => 'Etwas ist schiefgelaufen';
	@override String get generic_acknowledge => 'Ok';
	@override String get cancel => 'Abbrechen';
	@override String get connection_direct => 'Direkt';
	@override String get connection_relay => 'Relay';
	@override String transfer_eta({required Object speed, required Object eta}) => '${speed} - ~${eta} verbleibend';
}

// Path: pages
class _Translations$pages$de extends Translations$pages$en {
	_Translations$pages$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$send$de send = _Translations$pages$send$de._(_root);
	@override late final _Translations$pages$receive$de receive = _Translations$pages$receive$de._(_root);
	@override late final _Translations$pages$settings$de settings = _Translations$pages$settings$de._(_root);
}

// Path: common.page_titles
class _Translations$common$page_titles$de extends Translations$common$page_titles$en {
	_Translations$common$page_titles$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Einstellungen';
	@override String get send => 'Datei Senden';
	@override String get receive => 'Datei Empfangen';
}

// Path: common.navbar
class _Translations$common$navbar$de extends Translations$common$navbar$en {
	_Translations$common$navbar$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get send => 'Senden';
	@override String get receive => 'Empfangen';
	@override String get settings => 'Einstellungen';
}

// Path: pages.send
class _Translations$pages$send$de extends Translations$pages$send$en {
	_Translations$pages$send$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get send_file => 'Datei Senden';
	@override String get send_folder => 'Ordner Senden';
	@override String get permission_denied => 'Berechtigung benötigt, um Ordner zu senden';
	@override String get abort_transfer_title => 'Dateiübertragung abbrechen?';
	@override String get abort_transfer_message => 'Möchten Sie die laufende Dateiübertragung abbrechen?';
	@override String get abort_transfer_yes => 'Ja';
	@override String get abort_transfer_no => 'Nein';
	@override String get zip_failed => 'Beim Erstellen des ZIP-Archivs ist ein Fehler aufgetreten';
	@override String get clipboard_copied => 'Code in die Zwischenablage kopiert';
	@override String get status_waiting => 'Warten auf Empfänger';
	@override String get status_transferring => 'Datei wird übertragen';
	@override String connection_info({required Object type}) => 'Übertragung über: ${type}';
	@override String get status_initializing => 'Übertragung wird initialisiert';
	@override String get status_zipping => 'Zip-Datei wird erstellt';
	@override String status_zipping_progress({required Object progress}) => 'Zip-Datei wird erstellt: ${progress}';
	@override String get status_starting_transfer => 'Übertragung wird gestartet';
}

// Path: pages.receive
class _Translations$pages$receive$de extends Translations$pages$receive$en {
	_Translations$pages$receive$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get code_input_hint => 'Code eingeben';
	@override String get receive_button => 'Datei erhalten';
	@override String get status_connecting => 'Verbindung herstellen...';
	@override String get status_transferring => 'Datei wird übertragen';
	@override String get status_finished_title => 'Datei erhalten';
	@override String status_finished({required Object name}) => 'Datei erhalten: ${name}';
}

// Path: pages.settings
class _Translations$pages$settings$de extends Translations$pages$settings$en {
	_Translations$pages$settings$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get general_header => 'Allgemein';
	@override String get appearance_header => 'Erscheinungsbild';
	@override String get connection_header => 'Verbindung';
	@override String get language_label => 'Sprache';
	@override String get language_system => 'Systemstandard';
	@override String get theme_label => 'Design';
	@override String get theme_system => 'System';
	@override String get theme_light => 'Hell';
	@override String get theme_dark => 'Dunkel';
	@override String get dynamic_color_label => 'Dynamische Farben';
	@override String get dynamic_color_subtitle => 'Systemfarben verwenden (Android 12+)';
	@override String get rendezvous_url_label => 'Rendezvous Server URL';
	@override String get transmit_url_label => 'Transit Server URL';
	@override String get code_length_label => 'Code-Länge';
	@override String get accent_color_label => 'Akzentfarbe';
	@override String get reset_to_default => 'Auf Standard zurücksetzen';
	@override String get keep_screen_on_label => 'Bildschirm eingeschaltet lassen';
	@override String get keep_screen_on_subtitle => 'Ruhezustand während der Übertragung verhindern';
	@override String get share_app_label => 'App teilen';
	@override String get share_all_links => 'Alle Links teilen';
	@override String get app_version_label => 'App-Version';
}

/// The flat map containing all translations for locale <de>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsDe {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.page_titles.settings' => 'Einstellungen',
			'common.page_titles.send' => 'Datei Senden',
			'common.page_titles.receive' => 'Datei Empfangen',
			'common.navbar.send' => 'Senden',
			'common.navbar.receive' => 'Empfangen',
			'common.navbar.settings' => 'Einstellungen',
			'common.generic_error' => 'Etwas ist schiefgelaufen',
			'common.generic_acknowledge' => 'Ok',
			'common.cancel' => 'Abbrechen',
			'common.connection_direct' => 'Direkt',
			'common.connection_relay' => 'Relay',
			'common.transfer_eta' => ({required Object speed, required Object eta}) => '${speed} - ~${eta} verbleibend',
			'pages.send.send_file' => 'Datei Senden',
			'pages.send.send_folder' => 'Ordner Senden',
			'pages.send.permission_denied' => 'Berechtigung benötigt, um Ordner zu senden',
			'pages.send.abort_transfer_title' => 'Dateiübertragung abbrechen?',
			'pages.send.abort_transfer_message' => 'Möchten Sie die laufende Dateiübertragung abbrechen?',
			'pages.send.abort_transfer_yes' => 'Ja',
			'pages.send.abort_transfer_no' => 'Nein',
			'pages.send.zip_failed' => 'Beim Erstellen des ZIP-Archivs ist ein Fehler aufgetreten',
			'pages.send.clipboard_copied' => 'Code in die Zwischenablage kopiert',
			'pages.send.status_waiting' => 'Warten auf Empfänger',
			'pages.send.status_transferring' => 'Datei wird übertragen',
			'pages.send.connection_info' => ({required Object type}) => 'Übertragung über: ${type}',
			'pages.send.status_initializing' => 'Übertragung wird initialisiert',
			'pages.send.status_zipping' => 'Zip-Datei wird erstellt',
			'pages.send.status_zipping_progress' => ({required Object progress}) => 'Zip-Datei wird erstellt: ${progress}',
			'pages.send.status_starting_transfer' => 'Übertragung wird gestartet',
			'pages.receive.code_input_hint' => 'Code eingeben',
			'pages.receive.receive_button' => 'Datei erhalten',
			'pages.receive.status_connecting' => 'Verbindung herstellen...',
			'pages.receive.status_transferring' => 'Datei wird übertragen',
			'pages.receive.status_finished_title' => 'Datei erhalten',
			'pages.receive.status_finished' => ({required Object name}) => 'Datei erhalten: ${name}',
			'pages.settings.general_header' => 'Allgemein',
			'pages.settings.appearance_header' => 'Erscheinungsbild',
			'pages.settings.connection_header' => 'Verbindung',
			'pages.settings.language_label' => 'Sprache',
			'pages.settings.language_system' => 'Systemstandard',
			'pages.settings.theme_label' => 'Design',
			'pages.settings.theme_system' => 'System',
			'pages.settings.theme_light' => 'Hell',
			'pages.settings.theme_dark' => 'Dunkel',
			'pages.settings.dynamic_color_label' => 'Dynamische Farben',
			'pages.settings.dynamic_color_subtitle' => 'Systemfarben verwenden (Android 12+)',
			'pages.settings.rendezvous_url_label' => 'Rendezvous Server URL',
			'pages.settings.transmit_url_label' => 'Transit Server URL',
			'pages.settings.code_length_label' => 'Code-Länge',
			'pages.settings.accent_color_label' => 'Akzentfarbe',
			'pages.settings.reset_to_default' => 'Auf Standard zurücksetzen',
			'pages.settings.keep_screen_on_label' => 'Bildschirm eingeschaltet lassen',
			'pages.settings.keep_screen_on_subtitle' => 'Ruhezustand während der Übertragung verhindern',
			'pages.settings.share_app_label' => 'App teilen',
			'pages.settings.share_all_links' => 'Alle Links teilen',
			'pages.settings.app_version_label' => 'App-Version',
			_ => null,
		};
	}
}
