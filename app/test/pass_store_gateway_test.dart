// Ol1n Pass over the store: `*` while it lasts, never saved, part of "Obnovit nákupy".

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storyteller/packs/store_gateway.dart';

class _Store extends NoStoreGateway {
  _Store();

  final owned = <String>{'pack_cz_1'};
  final _changes = StreamController<Set<String>>.broadcast();
  int restores = 0;

  @override
  Future<Set<String>> entitlements() async => {...owned};

  @override
  Future<bool> owns(String productId) async => owned.contains(productId);

  @override
  Future<Set<String>> restore() async {
    restores++;
    return {...owned};
  }

  @override
  Stream<Set<String>> get changes => _changes.stream;

  void bought(String id) => _changes.add({...owned..add(id)});
}

void main() {
  test(
    'the Pass owns everything while it lasts, and a refund takes it back',
    () async {
      final pass = ValueNotifier(false);
      final g = PassStoreGateway(_Store(), pass);
      addTearDown(g.dispose);
      final seen = <Set<String>>[];
      g.changes.listen(seen.add);

      expect(await g.entitlements(), {'pack_cz_1'});
      expect(await g.owns('pack_de_2'), isFalse);

      pass.value = true;
      await pumpEventQueue();
      expect(await g.entitlements(), {'pack_cz_1', '*'});
      expect(await g.owns('pack_de_2'), isTrue);
      expect(seen.last, contains('*'));

      pass.value = false;
      await pumpEventQueue();
      expect(await g.owns('pack_de_2'), isFalse);
      expect(seen.last, isNot(contains('*')));
    },
  );

  test('a purchase while the Pass is on keeps the Pass', () async {
    final store = _Store();
    final g = PassStoreGateway(store, ValueNotifier(true));
    addTearDown(g.dispose);
    final seen = <Set<String>>[];
    g.changes.listen(seen.add);

    store.bought('pack_de_1');
    await pumpEventQueue();

    expect(seen.last, {'pack_cz_1', 'pack_de_1', '*'});
  });

  test('"Obnovit nákupy" restores the Pass too', () async {
    final store = _Store();
    var passRestores = 0;
    final g = PassStoreGateway(
      store,
      ValueNotifier(false),
      restorePass: () async => passRestores++,
    );
    addTearDown(g.dispose);

    expect(await g.restore(), {'pack_cz_1'});
    expect(passRestores, 1);
    expect(store.restores, 1);
  });

  test('Pass products are left to RevenueCat', () {
    expect(isPassProduct('com.ol1n.pass.lifetime.storyteller'), isTrue);
    expect(isPassProduct('pass_lifetime'), isTrue);
    expect(isPassProduct('pack_cz_1'), isFalse);
  });
}
