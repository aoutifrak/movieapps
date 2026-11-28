import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/features/search/data/search_repository.dart';

void main() {
  test(
    'search repository returns empty results without a catalog client',
    () async {
      final repository = SearchRepository();
      final result = await repository.searchMulti('lantern');
      expect(result['results'], isEmpty);
      expect(result['total_pages'], 0);
    },
  );
}
