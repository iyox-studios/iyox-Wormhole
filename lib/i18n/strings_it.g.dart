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
class TranslationsIt extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsIt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.it,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <it>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsIt _root = this; // ignore: unused_field

	@override 
	TranslationsIt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsIt(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$it common = _Translations$common$it._(_root);
	@override late final _Translations$pages$it pages = _Translations$pages$it._(_root);
}

// Path: common
class _Translations$common$it extends Translations$common$en {
	_Translations$common$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$common$page_titles$it page_titles = _Translations$common$page_titles$it._(_root);
	@override late final _Translations$common$navbar$it navbar = _Translations$common$navbar$it._(_root);
	@override String get generic_error => 'Qualcosa è andato storto';
	@override String get generic_acknowledge => 'Ok';
	@override String get cancel => 'Annulla';
	@override String get connection_direct => 'Diretto';
	@override String get connection_relay => 'Relay';
	@override String transfer_eta({required Object speed, required Object eta}) => '${speed} - ~${eta} rimanenti';
}

// Path: pages
class _Translations$pages$it extends Translations$pages$en {
	_Translations$pages$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$send$it send = _Translations$pages$send$it._(_root);
	@override late final _Translations$pages$receive$it receive = _Translations$pages$receive$it._(_root);
	@override late final _Translations$pages$settings$it settings = _Translations$pages$settings$it._(_root);
}

// Path: common.page_titles
class _Translations$common$page_titles$it extends Translations$common$page_titles$en {
	_Translations$common$page_titles$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Opzioni';
	@override String get send => 'Invia File';
	@override String get receive => 'Ricevi File';
}

// Path: common.navbar
class _Translations$common$navbar$it extends Translations$common$navbar$en {
	_Translations$common$navbar$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get send => 'Invia';
	@override String get receive => 'Ricevi';
	@override String get settings => 'Opzioni';
}

// Path: pages.send
class _Translations$pages$send$it extends Translations$pages$send$en {
	_Translations$pages$send$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get send_file => 'Invia file';
	@override String get send_folder => 'Invia cartella';
	@override String get permission_denied => 'È richiesto il permesso per inviare cartelle';
	@override String get abort_transfer_title => 'Annullare il trasferimento dei file?';
	@override String get abort_transfer_message => 'Vuoi annullare il trasferimento dei file in corso?';
	@override String get abort_transfer_yes => 'Sì';
	@override String get abort_transfer_no => 'No';
	@override String get zip_failed => 'Vi è stato un errore nella creazione del file compresso ZIP';
	@override String get clipboard_copied => 'Codice copiato nella clipboard';
	@override String get status_waiting => 'Aspettando il destinatario';
	@override String get status_transferring => 'Trasferendo i file';
	@override String connection_info({required Object type}) => 'Trasferimento via: ${type}';
	@override String get status_initializing => 'Inizializzando il trasferimento';
	@override String get status_zipping => 'Creando il file zip';
	@override String status_zipping_progress({required Object progress}) => 'Creando il file zip: ${progress}';
	@override String get status_starting_transfer => 'Iniziando il trasferimento';
}

// Path: pages.receive
class _Translations$pages$receive$it extends Translations$pages$receive$en {
	_Translations$pages$receive$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get code_input_hint => 'Inserisci il Codice';
	@override String get receive_button => 'Ricevendo i File';
	@override String get status_connecting => 'Connettendo...';
	@override String get status_transferring => 'Trasferendo i file';
	@override String get status_finished_title => 'File ricevuto';
	@override String status_finished({required Object name}) => 'Ricevuto file: ${name}';
}

// Path: pages.settings
class _Translations$pages$settings$it extends Translations$pages$settings$en {
	_Translations$pages$settings$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get general_header => 'Generali';
	@override String get appearance_header => 'Aspetto';
	@override String get connection_header => 'Connessione';
	@override String get language_label => 'Lingue';
	@override String get language_system => 'Default di sistema';
	@override String get theme_label => 'Tema';
	@override String get theme_system => 'Sistema';
	@override String get theme_light => 'Chiaro';
	@override String get theme_dark => 'Scuro';
	@override String get dynamic_color_label => 'Colori Dinamici';
	@override String get dynamic_color_subtitle => 'Usa colori di sistema (Android 12+)';
	@override String get rendezvous_url_label => 'URL del Server Rendezvous';
	@override String get transmit_url_label => 'URL del Server di Transito';
	@override String get code_length_label => 'Lunghezza del Codice';
	@override String get accent_color_label => 'Colore di Accento';
	@override String get reset_to_default => 'Resetta al Default';
	@override String get keep_screen_on_label => 'Mantieni schermo acceso';
	@override String get keep_screen_on_subtitle => 'Impedisci lo spegnimento dello schermo durante i trasferimenti';
	@override String get share_app_label => 'Condividi App';
	@override String get share_all_links => 'Condividi tutti i link';
	@override String get app_version_label => 'Versione App';
}

/// The flat map containing all translations for locale <it>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsIt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.page_titles.settings' => 'Opzioni',
			'common.page_titles.send' => 'Invia File',
			'common.page_titles.receive' => 'Ricevi File',
			'common.navbar.send' => 'Invia',
			'common.navbar.receive' => 'Ricevi',
			'common.navbar.settings' => 'Opzioni',
			'common.generic_error' => 'Qualcosa è andato storto',
			'common.generic_acknowledge' => 'Ok',
			'common.cancel' => 'Annulla',
			'common.connection_direct' => 'Diretto',
			'common.connection_relay' => 'Relay',
			'common.transfer_eta' => ({required Object speed, required Object eta}) => '${speed} - ~${eta} rimanenti',
			'pages.send.send_file' => 'Invia file',
			'pages.send.send_folder' => 'Invia cartella',
			'pages.send.permission_denied' => 'È richiesto il permesso per inviare cartelle',
			'pages.send.abort_transfer_title' => 'Annullare il trasferimento dei file?',
			'pages.send.abort_transfer_message' => 'Vuoi annullare il trasferimento dei file in corso?',
			'pages.send.abort_transfer_yes' => 'Sì',
			'pages.send.abort_transfer_no' => 'No',
			'pages.send.zip_failed' => 'Vi è stato un errore nella creazione del file compresso ZIP',
			'pages.send.clipboard_copied' => 'Codice copiato nella clipboard',
			'pages.send.status_waiting' => 'Aspettando il destinatario',
			'pages.send.status_transferring' => 'Trasferendo i file',
			'pages.send.connection_info' => ({required Object type}) => 'Trasferimento via: ${type}',
			'pages.send.status_initializing' => 'Inizializzando il trasferimento',
			'pages.send.status_zipping' => 'Creando il file zip',
			'pages.send.status_zipping_progress' => ({required Object progress}) => 'Creando il file zip: ${progress}',
			'pages.send.status_starting_transfer' => 'Iniziando il trasferimento',
			'pages.receive.code_input_hint' => 'Inserisci il Codice',
			'pages.receive.receive_button' => 'Ricevendo i File',
			'pages.receive.status_connecting' => 'Connettendo...',
			'pages.receive.status_transferring' => 'Trasferendo i file',
			'pages.receive.status_finished_title' => 'File ricevuto',
			'pages.receive.status_finished' => ({required Object name}) => 'Ricevuto file: ${name}',
			'pages.settings.general_header' => 'Generali',
			'pages.settings.appearance_header' => 'Aspetto',
			'pages.settings.connection_header' => 'Connessione',
			'pages.settings.language_label' => 'Lingue',
			'pages.settings.language_system' => 'Default di sistema',
			'pages.settings.theme_label' => 'Tema',
			'pages.settings.theme_system' => 'Sistema',
			'pages.settings.theme_light' => 'Chiaro',
			'pages.settings.theme_dark' => 'Scuro',
			'pages.settings.dynamic_color_label' => 'Colori Dinamici',
			'pages.settings.dynamic_color_subtitle' => 'Usa colori di sistema (Android 12+)',
			'pages.settings.rendezvous_url_label' => 'URL del Server Rendezvous',
			'pages.settings.transmit_url_label' => 'URL del Server di Transito',
			'pages.settings.code_length_label' => 'Lunghezza del Codice',
			'pages.settings.accent_color_label' => 'Colore di Accento',
			'pages.settings.reset_to_default' => 'Resetta al Default',
			'pages.settings.keep_screen_on_label' => 'Mantieni schermo acceso',
			'pages.settings.keep_screen_on_subtitle' => 'Impedisci lo spegnimento dello schermo durante i trasferimenti',
			'pages.settings.share_app_label' => 'Condividi App',
			'pages.settings.share_all_links' => 'Condividi tutti i link',
			'pages.settings.app_version_label' => 'Versione App',
			_ => null,
		};
	}
}
