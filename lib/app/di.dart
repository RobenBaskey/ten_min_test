import 'package:flutter_riverpod/misc.dart';

import '../features/notices/data/notices_data_providers.dart';
import '../features/notices/domain/debug_controls.dart';
import '../features/notices/domain/notice_repository.dart';

/// Binds domain interfaces to their data-layer implementations. This is the
/// only file outside `features/*/data` that imports the data layer, which
/// keeps screens independent of how notices are fetched.
List<Override> dataBindings() => [
  noticeRepositoryProvider.overrideWith(
    (ref) => ref.watch(noticeRepositoryImplProvider),
  ),
  debugControlsProvider.overrideWith(
    (ref) => ref.watch(mockNoticeServerProvider),
  ),
];
