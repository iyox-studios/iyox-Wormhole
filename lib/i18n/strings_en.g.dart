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
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$pages$en pages = Translations$pages$en.internal(_root);
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$common$page_titles$en page_titles = Translations$common$page_titles$en.internal(_root);
	late final Translations$common$navbar$en navbar = Translations$common$navbar$en.internal(_root);

	/// en: 'Something went wrong'
	String get generic_error => 'Something went wrong';

	/// en: 'Ok'
	String get generic_acknowledge => 'Ok';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Direct'
	String get connection_direct => 'Direct';

	/// en: 'Relay'
	String get connection_relay => 'Relay';

	/// en: '$speed - ~$eta left'
	String transfer_eta({required Object speed, required Object eta}) => '${speed} - ~${eta} left';
}

// Path: pages
class Translations$pages$en {
	Translations$pages$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$pages$send$en send = Translations$pages$send$en.internal(_root);
	late final Translations$pages$receive$en receive = Translations$pages$receive$en.internal(_root);
	late final Translations$pages$settings$en settings = Translations$pages$settings$en.internal(_root);
}

// Path: common.page_titles
class Translations$common$page_titles$en {
	Translations$common$page_titles$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Send File'
	String get send => 'Send File';

	/// en: 'Receive File'
	String get receive => 'Receive File';
}

// Path: common.navbar
class Translations$common$navbar$en {
	Translations$common$navbar$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Receive'
	String get receive => 'Receive';

	/// en: 'Settings'
	String get settings => 'Settings';
}

// Path: pages.send
class Translations$pages$send$en {
	Translations$pages$send$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Send file'
	String get send_file => 'Send file';

	/// en: 'Send folder'
	String get send_folder => 'Send folder';

	/// en: 'Permission required to send folders'
	String get permission_denied => 'Permission required to send folders';

	/// en: 'Abort file transfer?'
	String get abort_transfer_title => 'Abort file transfer?';

	/// en: 'Do you want to abort the current file transfer?'
	String get abort_transfer_message => 'Do you want to abort the current file transfer?';

	/// en: 'Yes'
	String get abort_transfer_yes => 'Yes';

	/// en: 'No'
	String get abort_transfer_no => 'No';

	/// en: 'An error occurred while creating the ZIP archive'
	String get zip_failed => 'An error occurred while creating the ZIP archive';

	/// en: 'Code copied to clipboard'
	String get clipboard_copied => 'Code copied to clipboard';

	/// en: 'Waiting for receiver'
	String get status_waiting => 'Waiting for receiver';

	/// en: 'Transferring file'
	String get status_transferring => 'Transferring file';

	/// en: 'Transferring via: $type'
	String connection_info({required Object type}) => 'Transferring via: ${type}';

	/// en: 'Initializing transfer'
	String get status_initializing => 'Initializing transfer';

	/// en: 'Creating zipfile'
	String get status_zipping => 'Creating zipfile';

	/// en: 'Creating zipfile: $progress'
	String status_zipping_progress({required Object progress}) => 'Creating zipfile: ${progress}';

	/// en: 'Starting transfer'
	String get status_starting_transfer => 'Starting transfer';
}

// Path: pages.receive
class Translations$pages$receive$en {
	Translations$pages$receive$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enter Code'
	String get code_input_hint => 'Enter Code';

	/// en: 'Receive File'
	String get receive_button => 'Receive File';

	/// en: 'Connecting...'
	String get status_connecting => 'Connecting...';

	/// en: 'Transferring file'
	String get status_transferring => 'Transferring file';

	/// en: 'File received'
	String get status_finished_title => 'File received';

	/// en: 'Received file: $name'
	String status_finished({required Object name}) => 'Received file: ${name}';
}

// Path: pages.settings
class Translations$pages$settings$en {
	Translations$pages$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'General'
	String get general_header => 'General';

	/// en: 'Appearance'
	String get appearance_header => 'Appearance';

	/// en: 'Connection'
	String get connection_header => 'Connection';

	/// en: 'Language'
	String get language_label => 'Language';

	/// en: 'System Default'
	String get language_system => 'System Default';

	/// en: 'Theme'
	String get theme_label => 'Theme';

	/// en: 'System'
	String get theme_system => 'System';

	/// en: 'Light'
	String get theme_light => 'Light';

	/// en: 'Dark'
	String get theme_dark => 'Dark';

	/// en: 'Dynamic Colors'
	String get dynamic_color_label => 'Dynamic Colors';

	/// en: 'Use system colors (Android 12+)'
	String get dynamic_color_subtitle => 'Use system colors (Android 12+)';

	/// en: 'Rendezvous Server URL'
	String get rendezvous_url_label => 'Rendezvous Server URL';

	/// en: 'Transit Server URL'
	String get transmit_url_label => 'Transit Server URL';

	/// en: 'Code Length'
	String get code_length_label => 'Code Length';

	/// en: 'Accent Color'
	String get accent_color_label => 'Accent Color';

	/// en: 'Reset to default'
	String get reset_to_default => 'Reset to default';

	/// en: 'Keep Screen On'
	String get keep_screen_on_label => 'Keep Screen On';

	/// en: 'Prevent screen from sleeping during transfers'
	String get keep_screen_on_subtitle => 'Prevent screen from sleeping during transfers';

	/// en: 'Share App'
	String get share_app_label => 'Share App';

	/// en: 'Share all links'
	String get share_all_links => 'Share all links';

	/// en: 'App Version'
	String get app_version_label => 'App Version';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.page_titles.settings' => 'Settings',
			'common.page_titles.send' => 'Send File',
			'common.page_titles.receive' => 'Receive File',
			'common.navbar.send' => 'Send',
			'common.navbar.receive' => 'Receive',
			'common.navbar.settings' => 'Settings',
			'common.generic_error' => 'Something went wrong',
			'common.generic_acknowledge' => 'Ok',
			'common.cancel' => 'Cancel',
			'common.connection_direct' => 'Direct',
			'common.connection_relay' => 'Relay',
			'common.transfer_eta' => ({required Object speed, required Object eta}) => '${speed} - ~${eta} left',
			'pages.send.send_file' => 'Send file',
			'pages.send.send_folder' => 'Send folder',
			'pages.send.permission_denied' => 'Permission required to send folders',
			'pages.send.abort_transfer_title' => 'Abort file transfer?',
			'pages.send.abort_transfer_message' => 'Do you want to abort the current file transfer?',
			'pages.send.abort_transfer_yes' => 'Yes',
			'pages.send.abort_transfer_no' => 'No',
			'pages.send.zip_failed' => 'An error occurred while creating the ZIP archive',
			'pages.send.clipboard_copied' => 'Code copied to clipboard',
			'pages.send.status_waiting' => 'Waiting for receiver',
			'pages.send.status_transferring' => 'Transferring file',
			'pages.send.connection_info' => ({required Object type}) => 'Transferring via: ${type}',
			'pages.send.status_initializing' => 'Initializing transfer',
			'pages.send.status_zipping' => 'Creating zipfile',
			'pages.send.status_zipping_progress' => ({required Object progress}) => 'Creating zipfile: ${progress}',
			'pages.send.status_starting_transfer' => 'Starting transfer',
			'pages.receive.code_input_hint' => 'Enter Code',
			'pages.receive.receive_button' => 'Receive File',
			'pages.receive.status_connecting' => 'Connecting...',
			'pages.receive.status_transferring' => 'Transferring file',
			'pages.receive.status_finished_title' => 'File received',
			'pages.receive.status_finished' => ({required Object name}) => 'Received file: ${name}',
			'pages.settings.general_header' => 'General',
			'pages.settings.appearance_header' => 'Appearance',
			'pages.settings.connection_header' => 'Connection',
			'pages.settings.language_label' => 'Language',
			'pages.settings.language_system' => 'System Default',
			'pages.settings.theme_label' => 'Theme',
			'pages.settings.theme_system' => 'System',
			'pages.settings.theme_light' => 'Light',
			'pages.settings.theme_dark' => 'Dark',
			'pages.settings.dynamic_color_label' => 'Dynamic Colors',
			'pages.settings.dynamic_color_subtitle' => 'Use system colors (Android 12+)',
			'pages.settings.rendezvous_url_label' => 'Rendezvous Server URL',
			'pages.settings.transmit_url_label' => 'Transit Server URL',
			'pages.settings.code_length_label' => 'Code Length',
			'pages.settings.accent_color_label' => 'Accent Color',
			'pages.settings.reset_to_default' => 'Reset to default',
			'pages.settings.keep_screen_on_label' => 'Keep Screen On',
			'pages.settings.keep_screen_on_subtitle' => 'Prevent screen from sleeping during transfers',
			'pages.settings.share_app_label' => 'Share App',
			'pages.settings.share_all_links' => 'Share all links',
			'pages.settings.app_version_label' => 'App Version',
			_ => null,
		};
	}
}
