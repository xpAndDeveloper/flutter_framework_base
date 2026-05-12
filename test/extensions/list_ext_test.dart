import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  group('ListExt', () {
    group('firstOrNull', () {
      test('非空列表返回第一个', () => expect([1, 2, 3].firstOrNull, 1));
      test('空列表返回 null', () => expect(<int>[].firstOrNull, null));
    });

    group('lastOrNull', () {
      test('非空列表返回最后一个', () => expect([1, 2, 3].lastOrNull, 3));
      test('空列表返回 null', () => expect(<int>[].lastOrNull, null));
    });

    group('groupBy', () {
      test('按 key 分组', () {
        final result = ['a', 'bb', 'c', 'dd'].groupBy((s) => s.length);
        expect(result[1], ['a', 'c']);
        expect(result[2], ['bb', 'dd']);
      });
      test('空列表返回空 Map', () {
        expect(<String>[].groupBy((s) => s.length), {});
      });
    });

    group('distinctBy', () {
      test('去重', () {
        final result = [1, 2, 2, 3, 1].distinctBy((e) => e);
        expect(result, [1, 2, 3]);
      });
      test('按属性去重', () {
        final result = ['a', 'bb', 'cc', 'ddd'].distinctBy((s) => s.length);
        expect(result, ['a', 'bb', 'ddd']);
      });
    });

    group('chunk', () {
      test('均等分块', () => expect([1, 2, 3, 4].chunk(2), [[1, 2], [3, 4]]));
      test('不均等分块', () => expect([1, 2, 3, 4, 5].chunk(2), [[1, 2], [3, 4], [5]]));
      test('空列表', () => expect(<int>[].chunk(2), []));
      test('size 大于列表长度', () => expect([1, 2].chunk(5), [[1, 2]]));
    });
  });
}
