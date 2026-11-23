import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_comlek_carki/oyun_comlek_carki.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(comlekCarkiConfig.title.length, 33);
    expect(comlekCarkiConfig.tagline.length, 33);
    for (final s in comlekCarkiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(comlekCarkiConfig.gameId, comlekCarkiId);
    expect(comlekCarkiRules.gameId, comlekCarkiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(comlekCarkiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: comlekCarkiId, optionalMechanics: comlekCarkiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(comlekCarkiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
