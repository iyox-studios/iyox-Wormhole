import 'package:flutter_test/flutter_test.dart';
import 'package:iyox_wormhole/utils/zip.dart';

void main() {
  group('extractFolderName', () {
    test('extracts folder name from nested Android SAF tree URI', () {
      const uri =
          'content://com.android.externalstorage.documents/tree/primary%3ADocuments%2FWork%2FMyFolder';
      expect(extractFolderName(uri), 'MyFolder');
    });

    test('extracts folder name from root Android SAF tree URI', () {
      const uri =
          'content://com.android.externalstorage.documents/tree/primary%3AMyFolder';
      expect(extractFolderName(uri), 'MyFolder');
    });

    test('handles colons inside folder names', () {
      const uri =
          'content://com.android.externalstorage.documents/tree/primary%3AWork%2F2026%3ANotes';
      expect(extractFolderName(uri), '2026:Notes');
    });
  });

  group('extractRelativeZipPath', () {
    test('strips full nested SAF prefix without corrupting path', () {
      const folderUri =
          'content://com.android.externalstorage.documents/tree/primary%3ADocuments%2FMyFolder';
      const fileUri =
          'content://com.android.externalstorage.documents/tree/primary%3ADocuments%2FMyFolder/document/primary%3ADocuments%2FMyFolder%2Fsub%2Freport.pdf';
      expect(extractRelativeZipPath(folderUri, fileUri), 'sub/report.pdf');
    });

    test('strips root SAF prefix without leaving leading slash', () {
      const folderUri =
          'content://com.android.externalstorage.documents/tree/primary%3AMyFolder';
      const fileUri =
          'content://com.android.externalstorage.documents/tree/primary%3AMyFolder/document/primary%3AMyFolder%2Fphoto.jpg';
      expect(extractRelativeZipPath(folderUri, fileUri), 'photo.jpg');
    });

    test('returns empty string when fileUri matches folderUri', () {
      const folderUri =
          'content://com.android.externalstorage.documents/tree/primary%3ADocuments%2FMyFolder';
      const fileUri =
          'content://com.android.externalstorage.documents/tree/primary%3ADocuments%2FMyFolder/document/primary%3ADocuments%2FMyFolder';
      expect(extractRelativeZipPath(folderUri, fileUri), '');
    });

    test('handles regular filesystem paths', () {
      expect(
        extractRelativeZipPath('/tmp/MyFolder', '/tmp/MyFolder/nested/a.txt'),
        'nested/a.txt',
      );
    });
  });
}
