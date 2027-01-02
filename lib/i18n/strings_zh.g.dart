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
class TranslationsZh extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsZh({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zh,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsZh _root = this; // ignore: unused_field

	@override 
	TranslationsZh $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZh(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$zh common = _Translations$common$zh._(_root);
	@override late final _Translations$pages$zh pages = _Translations$pages$zh._(_root);
}

// Path: common
class _Translations$common$zh extends Translations$common$en {
	_Translations$common$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override late final _Translations$common$page_titles$zh page_titles = _Translations$common$page_titles$zh._(_root);
	@override late final _Translations$common$navbar$zh navbar = _Translations$common$navbar$zh._(_root);
	@override String get generic_error => '发生了错误';
	@override String get generic_acknowledge => '确定';
	@override String get cancel => '取消';
	@override String get connection_direct => '直连';
	@override String get connection_relay => '中继';
	@override String transfer_eta({required Object speed, required Object eta}) => '${speed} - 剩余约 ${eta}';
}

// Path: pages
class _Translations$pages$zh extends Translations$pages$en {
	_Translations$pages$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$send$zh send = _Translations$pages$send$zh._(_root);
	@override late final _Translations$pages$receive$zh receive = _Translations$pages$receive$zh._(_root);
	@override late final _Translations$pages$settings$zh settings = _Translations$pages$settings$zh._(_root);
}

// Path: common.page_titles
class _Translations$common$page_titles$zh extends Translations$common$page_titles$en {
	_Translations$common$page_titles$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get settings => '设置';
	@override String get send => '发送文件';
	@override String get receive => '接收文件';
}

// Path: common.navbar
class _Translations$common$navbar$zh extends Translations$common$navbar$en {
	_Translations$common$navbar$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get send => '发送';
	@override String get receive => '接收';
	@override String get settings => '设置';
}

// Path: pages.send
class _Translations$pages$send$zh extends Translations$pages$send$en {
	_Translations$pages$send$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get send_file => '发送文件';
	@override String get send_folder => '发送文件夹';
	@override String get permission_denied => '发送文件夹需要权限';
	@override String get abort_transfer_title => '中止文件传输？';
	@override String get abort_transfer_message => '你确定要中止当前的文件传输吗？';
	@override String get abort_transfer_yes => '中止';
	@override String get abort_transfer_no => '继续';
	@override String get zip_failed => '创建压缩文件时出错';
	@override String get clipboard_copied => '代码已复制到剪贴板';
	@override String get status_waiting => '等待接收方';
	@override String get status_transferring => '正在传输文件';
	@override String connection_info({required Object type}) => '传输方式：${type}';
	@override String get status_initializing => '正在初始化传输';
	@override String get status_zipping => '正在创建压缩包';
	@override String status_zipping_progress({required Object progress}) => '压缩中：${progress}';
	@override String get status_starting_transfer => '开始传输';
}

// Path: pages.receive
class _Translations$pages$receive$zh extends Translations$pages$receive$en {
	_Translations$pages$receive$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get code_input_hint => '输入代码';
	@override String get receive_button => '接收文件';
	@override String get status_connecting => '正在连接…';
	@override String get status_transferring => '正在传输文件';
	@override String get status_finished_title => '已接收文件';
	@override String status_finished({required Object name}) => '已接收文件：${name}';
}

// Path: pages.settings
class _Translations$pages$settings$zh extends Translations$pages$settings$en {
	_Translations$pages$settings$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get general_header => '通用';
	@override String get appearance_header => '外观';
	@override String get connection_header => '连接';
	@override String get language_label => '语言';
	@override String get language_system => '跟随系统';
	@override String get theme_label => '主题';
	@override String get theme_system => '系统';
	@override String get theme_light => '浅色';
	@override String get theme_dark => '深色';
	@override String get dynamic_color_label => '动态配色';
	@override String get dynamic_color_subtitle => '使用系统配色（Android 12+）';
	@override String get rendezvous_url_label => '中继服务器 URL';
	@override String get transmit_url_label => '传输服务器 URL';
	@override String get code_length_label => '验证码长度';
	@override String get accent_color_label => '强调色';
	@override String get reset_to_default => '恢复默认设置';
	@override String get keep_screen_on_label => '保持屏幕常亮';
	@override String get keep_screen_on_subtitle => '传输期间防止屏幕自动熄灭';
	@override String get share_app_label => '分享应用';
	@override String get share_all_links => '分享所有链接';
	@override String get app_version_label => '应用版本';
}

/// The flat map containing all translations for locale <zh>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsZh {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.page_titles.settings' => '设置',
			'common.page_titles.send' => '发送文件',
			'common.page_titles.receive' => '接收文件',
			'common.navbar.send' => '发送',
			'common.navbar.receive' => '接收',
			'common.navbar.settings' => '设置',
			'common.generic_error' => '发生了错误',
			'common.generic_acknowledge' => '确定',
			'common.cancel' => '取消',
			'common.connection_direct' => '直连',
			'common.connection_relay' => '中继',
			'common.transfer_eta' => ({required Object speed, required Object eta}) => '${speed} - 剩余约 ${eta}',
			'pages.send.send_file' => '发送文件',
			'pages.send.send_folder' => '发送文件夹',
			'pages.send.permission_denied' => '发送文件夹需要权限',
			'pages.send.abort_transfer_title' => '中止文件传输？',
			'pages.send.abort_transfer_message' => '你确定要中止当前的文件传输吗？',
			'pages.send.abort_transfer_yes' => '中止',
			'pages.send.abort_transfer_no' => '继续',
			'pages.send.zip_failed' => '创建压缩文件时出错',
			'pages.send.clipboard_copied' => '代码已复制到剪贴板',
			'pages.send.status_waiting' => '等待接收方',
			'pages.send.status_transferring' => '正在传输文件',
			'pages.send.connection_info' => ({required Object type}) => '传输方式：${type}',
			'pages.send.status_initializing' => '正在初始化传输',
			'pages.send.status_zipping' => '正在创建压缩包',
			'pages.send.status_zipping_progress' => ({required Object progress}) => '压缩中：${progress}',
			'pages.send.status_starting_transfer' => '开始传输',
			'pages.receive.code_input_hint' => '输入代码',
			'pages.receive.receive_button' => '接收文件',
			'pages.receive.status_connecting' => '正在连接…',
			'pages.receive.status_transferring' => '正在传输文件',
			'pages.receive.status_finished_title' => '已接收文件',
			'pages.receive.status_finished' => ({required Object name}) => '已接收文件：${name}',
			'pages.settings.general_header' => '通用',
			'pages.settings.appearance_header' => '外观',
			'pages.settings.connection_header' => '连接',
			'pages.settings.language_label' => '语言',
			'pages.settings.language_system' => '跟随系统',
			'pages.settings.theme_label' => '主题',
			'pages.settings.theme_system' => '系统',
			'pages.settings.theme_light' => '浅色',
			'pages.settings.theme_dark' => '深色',
			'pages.settings.dynamic_color_label' => '动态配色',
			'pages.settings.dynamic_color_subtitle' => '使用系统配色（Android 12+）',
			'pages.settings.rendezvous_url_label' => '中继服务器 URL',
			'pages.settings.transmit_url_label' => '传输服务器 URL',
			'pages.settings.code_length_label' => '验证码长度',
			'pages.settings.accent_color_label' => '强调色',
			'pages.settings.reset_to_default' => '恢复默认设置',
			'pages.settings.keep_screen_on_label' => '保持屏幕常亮',
			'pages.settings.keep_screen_on_subtitle' => '传输期间防止屏幕自动熄灭',
			'pages.settings.share_app_label' => '分享应用',
			'pages.settings.share_all_links' => '分享所有链接',
			'pages.settings.app_version_label' => '应用版本',
			_ => null,
		};
	}
}
