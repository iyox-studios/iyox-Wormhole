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
class TranslationsCs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsCs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.cs,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <cs>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsCs _root = this; // ignore: unused_field

	@override 
	TranslationsCs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsCs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$cs common = _Translations$common$cs._(_root);
	@override late final _Translations$pages$cs pages = _Translations$pages$cs._(_root);
}

// Path: common
class _Translations$common$cs extends Translations$common$en {
	_Translations$common$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$common$page_titles$cs page_titles = _Translations$common$page_titles$cs._(_root);
	@override late final _Translations$common$navbar$cs navbar = _Translations$common$navbar$cs._(_root);
	@override String get generic_error => 'Něco se nepovedlo';
	@override String get generic_acknowledge => 'OK';
	@override String get cancel => 'Zrušit';
	@override String get connection_direct => 'Přímé';
	@override String get connection_relay => 'Relay';
	@override String transfer_eta({required Object speed, required Object eta}) => '${speed} - zbývá ~${eta}';
}

// Path: pages
class _Translations$pages$cs extends Translations$pages$en {
	_Translations$pages$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$send$cs send = _Translations$pages$send$cs._(_root);
	@override late final _Translations$pages$receive$cs receive = _Translations$pages$receive$cs._(_root);
	@override late final _Translations$pages$settings$cs settings = _Translations$pages$settings$cs._(_root);
}

// Path: common.page_titles
class _Translations$common$page_titles$cs extends Translations$common$page_titles$en {
	_Translations$common$page_titles$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Nastavení';
	@override String get send => 'Odeslat soubor';
	@override String get receive => 'Přijmout soubor';
}

// Path: common.navbar
class _Translations$common$navbar$cs extends Translations$common$navbar$en {
	_Translations$common$navbar$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get send => 'Odeslat';
	@override String get receive => 'Přijmout';
	@override String get settings => 'Nastavení';
}

// Path: pages.send
class _Translations$pages$send$cs extends Translations$pages$send$en {
	_Translations$pages$send$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get send_file => 'Odeslat soubor';
	@override String get send_folder => 'Odeslat složku';
	@override String get permission_denied => 'Pro odeslání složek je potřeba oprávnění';
	@override String get abort_transfer_title => 'Zrušit probíhající přenos?';
	@override String get abort_transfer_message => 'Opravdu chcete zrušit aktuálně běžící přenos souboru?';
	@override String get abort_transfer_yes => 'Ano';
	@override String get abort_transfer_no => 'Ne';
	@override String get zip_failed => 'Při vytváření ZIP archivu došlo k chybě';
	@override String get clipboard_copied => 'Kód byl zkopírován do schránky';
	@override String get status_waiting => 'Čeká se na příjemce';
	@override String get status_transferring => 'Probíhá přenos';
	@override String connection_info({required Object type}) => 'Přenos přes: ${type}';
	@override String get status_initializing => 'Přenos se připravuje';
	@override String get status_zipping => 'Vytváření ZIP archivu';
	@override String status_zipping_progress({required Object progress}) => 'Vytváření ZIP: ${progress}';
	@override String get status_starting_transfer => 'Zahajování přenosu';
}

// Path: pages.receive
class _Translations$pages$receive$cs extends Translations$pages$receive$en {
	_Translations$pages$receive$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get code_input_hint => 'Zadejte kód';
	@override String get receive_button => 'Přijmout soubor';
	@override String get status_connecting => 'Připojování...';
	@override String get status_transferring => 'Přenášení souboru';
	@override String get status_finished_title => 'Soubor přijat';
	@override String status_finished({required Object name}) => 'Přijatý soubor: ${name}';
}

// Path: pages.settings
class _Translations$pages$settings$cs extends Translations$pages$settings$en {
	_Translations$pages$settings$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get general_header => 'Obecné';
	@override String get appearance_header => 'Vzhled';
	@override String get connection_header => 'Připojení';
	@override String get language_label => 'Jazyk';
	@override String get language_system => 'Výchozí (systém)';
	@override String get theme_label => 'Vzhled';
	@override String get theme_system => 'Dle nastavení systému';
	@override String get theme_light => 'Světlý';
	@override String get theme_dark => 'Tmavý';
	@override String get dynamic_color_label => 'Paleta barev';
	@override String get dynamic_color_subtitle => 'Použít systémové barvy (Android 12+)';
	@override String get rendezvous_url_label => 'URL Rendezvous serveru';
	@override String get transmit_url_label => 'URL Transit serveru';
	@override String get code_length_label => 'Délka kódu';
	@override String get accent_color_label => 'Doplňková barva';
	@override String get reset_to_default => 'Resetovat nastavení';
	@override String get keep_screen_on_label => 'Ponechat obrazovku zapnutou';
	@override String get keep_screen_on_subtitle => 'Zabránit uspání obrazovky během přenosu';
	@override String get share_app_label => 'Sdílet aplikaci';
	@override String get share_all_links => 'Sdílet všechny odkazy';
	@override String get app_version_label => 'Verze aplikace';
}

/// The flat map containing all translations for locale <cs>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsCs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.page_titles.settings' => 'Nastavení',
			'common.page_titles.send' => 'Odeslat soubor',
			'common.page_titles.receive' => 'Přijmout soubor',
			'common.navbar.send' => 'Odeslat',
			'common.navbar.receive' => 'Přijmout',
			'common.navbar.settings' => 'Nastavení',
			'common.generic_error' => 'Něco se nepovedlo',
			'common.generic_acknowledge' => 'OK',
			'common.cancel' => 'Zrušit',
			'common.connection_direct' => 'Přímé',
			'common.connection_relay' => 'Relay',
			'common.transfer_eta' => ({required Object speed, required Object eta}) => '${speed} - zbývá ~${eta}',
			'pages.send.send_file' => 'Odeslat soubor',
			'pages.send.send_folder' => 'Odeslat složku',
			'pages.send.permission_denied' => 'Pro odeslání složek je potřeba oprávnění',
			'pages.send.abort_transfer_title' => 'Zrušit probíhající přenos?',
			'pages.send.abort_transfer_message' => 'Opravdu chcete zrušit aktuálně běžící přenos souboru?',
			'pages.send.abort_transfer_yes' => 'Ano',
			'pages.send.abort_transfer_no' => 'Ne',
			'pages.send.zip_failed' => 'Při vytváření ZIP archivu došlo k chybě',
			'pages.send.clipboard_copied' => 'Kód byl zkopírován do schránky',
			'pages.send.status_waiting' => 'Čeká se na příjemce',
			'pages.send.status_transferring' => 'Probíhá přenos',
			'pages.send.connection_info' => ({required Object type}) => 'Přenos přes: ${type}',
			'pages.send.status_initializing' => 'Přenos se připravuje',
			'pages.send.status_zipping' => 'Vytváření ZIP archivu',
			'pages.send.status_zipping_progress' => ({required Object progress}) => 'Vytváření ZIP: ${progress}',
			'pages.send.status_starting_transfer' => 'Zahajování přenosu',
			'pages.receive.code_input_hint' => 'Zadejte kód',
			'pages.receive.receive_button' => 'Přijmout soubor',
			'pages.receive.status_connecting' => 'Připojování...',
			'pages.receive.status_transferring' => 'Přenášení souboru',
			'pages.receive.status_finished_title' => 'Soubor přijat',
			'pages.receive.status_finished' => ({required Object name}) => 'Přijatý soubor: ${name}',
			'pages.settings.general_header' => 'Obecné',
			'pages.settings.appearance_header' => 'Vzhled',
			'pages.settings.connection_header' => 'Připojení',
			'pages.settings.language_label' => 'Jazyk',
			'pages.settings.language_system' => 'Výchozí (systém)',
			'pages.settings.theme_label' => 'Vzhled',
			'pages.settings.theme_system' => 'Dle nastavení systému',
			'pages.settings.theme_light' => 'Světlý',
			'pages.settings.theme_dark' => 'Tmavý',
			'pages.settings.dynamic_color_label' => 'Paleta barev',
			'pages.settings.dynamic_color_subtitle' => 'Použít systémové barvy (Android 12+)',
			'pages.settings.rendezvous_url_label' => 'URL Rendezvous serveru',
			'pages.settings.transmit_url_label' => 'URL Transit serveru',
			'pages.settings.code_length_label' => 'Délka kódu',
			'pages.settings.accent_color_label' => 'Doplňková barva',
			'pages.settings.reset_to_default' => 'Resetovat nastavení',
			'pages.settings.keep_screen_on_label' => 'Ponechat obrazovku zapnutou',
			'pages.settings.keep_screen_on_subtitle' => 'Zabránit uspání obrazovky během přenosu',
			'pages.settings.share_app_label' => 'Sdílet aplikaci',
			'pages.settings.share_all_links' => 'Sdílet všechny odkazy',
			'pages.settings.app_version_label' => 'Verze aplikace',
			_ => null,
		};
	}
}
