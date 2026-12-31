import 'package:flutter_test/flutter_test.dart';

import '../../../../tool/release/release_version.dart';

void main() {
  group('resolveReleaseVersion', () {
    test('increments the latest release tag patch version', () {
      expect(
        resolveReleaseVersion(tags: ['v3.0.9', 'v3.0.10'], manualVersion: null),
        '3.0.11',
      );
    });

    test('increments the latest stable semver tag across minor versions', () {
      expect(
        resolveReleaseVersion(
          tags: ['v3.0.10', 'v3.3.6', 'nightly-20260522'],
          manualVersion: null,
        ),
        '3.3.7',
      );
    });

    test('falls back to the first release version when no tags exist', () {
      expect(
        resolveReleaseVersion(tags: const [], manualVersion: null),
        '3.0.0',
      );
    });

    test('only accepts stable releases above the previous stable tag', () {
      const tags = ['v3.7.0', 'nightly-202612', 'v3.8.0-rc.1'];
      for (final version in ['3.6.9', '3.7.0', '3.7.1-nightly.20261231']) {
        expect(
          () => resolveReleaseVersion(tags: tags, manualVersion: version),
          throwsArgumentError,
        );
      }
      for (final version in ['3.7.1', '3.8.0', '4.0.0']) {
        expect(
          resolveReleaseVersion(tags: tags, manualVersion: version),
          version,
        );
      }
    });

    test('rejects manual versions that do not move past the latest tag', () {
      expect(
        () => resolveReleaseVersion(tags: ['v3.0.10'], manualVersion: '3.0.2'),
        throwsArgumentError,
      );
    });
  });
}
