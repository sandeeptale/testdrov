import 'package:flutter_test/flutter_test.dart';
import 'package:project_aether/features/raid/domain/services/raid_service.dart';

void main() {
  group('RaidService Concurrency Tests', () {
    late RaidService raidService;

    setUp(() {
      raidService = RaidService();
    });

    test('Exactly 15 users succeed out of 50 simultaneous joins', () async {
      // Create 50 simultaneous join requests
      final List<Future<bool>> requests = [];
      for (int i = 0; i < 50; i++) {
        requests.add(raidService.joinRaid('user_$i'));
      }

      // Wait for all to complete
      final results = await Future.wait(requests);

      // Count successes
      final successes = results.where((result) => result).length;
      final failures = results.where((result) => !result).length;

      // Assertions
      expect(successes, equals(15), reason: 'Exactly 15 slots should be filled.');
      expect(failures, equals(35), reason: 'Exactly 35 requests should fail gracefully.');
      expect(raidService.currentSlotsFilled, equals(15), reason: 'Service state should reflect 15 slots filled.');
    });
  });
}
