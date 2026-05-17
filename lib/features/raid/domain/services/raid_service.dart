import 'package:project_aether/core/utils/mutex.dart';

class RaidService {
  static const int maxSlots = 15;
  int _currentSlotsFilled = 0;
  final Set<String> _joinedUsers = {};
  final Mutex _mutex = Mutex();

  Future<bool> joinRaid(String userId) async {
    return _mutex.synchronized(() async {
      // Simulate network latency to test concurrency holes
      await Future.delayed(const Duration(milliseconds: 10));

      if (_joinedUsers.contains(userId)) {
        return false; // Already joined
      }

      if (_currentSlotsFilled >= maxSlots) {
        return false; // Raid is full
      }

      _currentSlotsFilled++;
      _joinedUsers.add(userId);
      return true;
    });
  }

  // Helper method for UI to know the current slots (not strictly atomic for UI reads)
  int get currentSlotsFilled => _currentSlotsFilled;
  
  // Reset for testing
  void reset() {
    _currentSlotsFilled = 0;
    _joinedUsers.clear();
  }
}
