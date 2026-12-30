import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pick_or_save/pick_or_save.dart';
import 'package:uri_content/uri_content.dart';

/// Extracts the logical path from either an Android SAF `content://` URI
/// (e.g. `.../tree/primary%3ADocuments%2FMyFolder` -> `Documents/MyFolder`)
/// or a regular file path/URI.
String extractDocumentPath(String uriString) {
  final parsed = Uri.parse(uriString);
  String rawPath;
  if (parsed.scheme == 'content') {
    if (parsed.pathSegments.isEmpty) return '';
    final lastSegment = parsed.pathSegments.last;
    final colonIndex = lastSegment.indexOf(':');
    rawPath = colonIndex >= 0
        ? lastSegment.substring(colonIndex + 1)
        : lastSegment;
  } else {
    rawPath = parsed.path;
  }

  return rawPath
      .replaceAll('\\', '/')
      .replaceFirst(RegExp(r'^/+'), '')
      .replaceFirst(RegExp(r'/+$'), '');
}

/// Extracts a safe folder name from a SAF directory URI or filesystem path.
String extractFolderName(String folderUri) {
  final docPath = extractDocumentPath(folderUri);
  final segments = docPath.split('/').where((s) => s.isNotEmpty).toList();
  final candidate = segments.isNotEmpty ? segments.last : '';
  if (candidate.isEmpty || candidate == '.' || candidate == '..') {
    return 'archive';
  }
  return candidate;
}

/// Computes the archive-relative entry path for [fileUri] inside [folderUri].
/// Returns an empty string if [fileUri] refers to the root folder itself.
String extractRelativeZipPath(
  String folderUri,
  String fileUri, {
  String? fallbackName,
}) {
  final basePath = extractDocumentPath(folderUri);
  final filePath = extractDocumentPath(fileUri);

  if (basePath.isNotEmpty) {
    if (filePath == basePath) {
      return '';
    }
    final prefix = '$basePath/';
    if (filePath.startsWith(prefix)) {
      return filePath.substring(prefix.length);
    }
  }

  if (fallbackName != null && fallbackName.isNotEmpty) {
    return fallbackName
        .replaceAll('\\', '/')
        .replaceFirst(RegExp(r'^/+'), '')
        .replaceFirst(RegExp(r'/+$'), '');
  }

  final segments = filePath.split('/').where((s) => s.isNotEmpty).toList();
  return segments.isNotEmpty ? segments.last : '';
}

Stream<ZipProgress> zipFolder(
    String folderUri, List<DocumentFile> files) async* {
  final folderName = extractFolderName(folderUri);
  final tempDir = await getTemporaryDirectory();
  final zipFile = File('${tempDir.path}/$folderName.zip');
  final stagingFile = File(
    '${tempDir.path}/.zip_entry_${DateTime.now().microsecondsSinceEpoch}.tmp',
  );

  final totalFiles = files.length;
  int processedFiles = 0;

  final encoder = ZipFileEncoder();
  bool encoderOpen = false;
  bool completed = false;
  final uriContent = UriContent();

  try {
    encoder.create(zipFile.path);
    encoderOpen = true;

    for (final file in files) {
      final relativePath = extractRelativeZipPath(
        folderUri,
        file.uri,
        fallbackName: file.name,
      );

      if (relativePath.isEmpty) {
        processedFiles++;
        yield ZipProgress(
          processedFiles: processedFiles,
          totalFiles: totalFiles,
          zipFilePath: null,
        );
        continue;
      }

      if (file.isDirectory) {
        encoder.addArchiveFile(ArchiveFile.directory(relativePath));
        processedFiles++;
        yield ZipProgress(
          processedFiles: processedFiles,
          totalFiles: totalFiles,
          zipFilePath: null,
        );
        continue;
      }

      final sink = stagingFile.openWrite();
      try {
        await for (final chunk
            in uriContent.getContentStream(Uri.parse(file.uri))) {
          sink.add(chunk);
        }
        await sink.flush();
      } finally {
        await sink.close();
      }

      await encoder.addFile(stagingFile, relativePath);
      if (await stagingFile.exists()) {
        await stagingFile.delete();
      }

      processedFiles++;
      yield ZipProgress(
        processedFiles: processedFiles,
        totalFiles: totalFiles,
        zipFilePath: null,
      );
    }

    await encoder.close();
    encoderOpen = false;
    completed = true;

    yield ZipProgress(
      processedFiles: totalFiles,
      totalFiles: totalFiles,
      zipFilePath: zipFile.path,
    );
  } finally {
    if (encoderOpen) {
      await encoder.close();
    }
    if (await stagingFile.exists()) {
      await stagingFile.delete();
    }
    if (!completed && await zipFile.exists()) {
      await zipFile.delete();
    }
  }
}

class ZipProgress {
  final int processedFiles;
  final int totalFiles;
  final String? zipFilePath;

  ZipProgress({
    required this.processedFiles,
    required this.totalFiles,
    this.zipFilePath,
  });
}
