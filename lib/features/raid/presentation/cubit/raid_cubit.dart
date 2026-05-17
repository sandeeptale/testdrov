import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:project_aether/features/raid/domain/services/raid_service.dart';

abstract class RaidState extends Equatable {
  const RaidState();

  @override
  List<Object> get props => [];
}

class RaidInitial extends RaidState {
  final int slotsFilled;
  const RaidInitial(this.slotsFilled);

  @override
  List<Object> get props => [slotsFilled];
}

class RaidLoading extends RaidState {
  final int slotsFilled;
  const RaidLoading(this.slotsFilled);

  @override
  List<Object> get props => [slotsFilled];
}

class RaidSuccess extends RaidState {
  final int slotsFilled;
  const RaidSuccess(this.slotsFilled);

  @override
  List<Object> get props => [slotsFilled];
}

class RaidFailure extends RaidState {
  final int slotsFilled;
  final String message;
  const RaidFailure(this.slotsFilled, this.message);

  @override
  List<Object> get props => [slotsFilled, message];
}

class RaidCubit extends Cubit<RaidState> {
  final RaidService _raidService;
  
  RaidCubit(this._raidService) : super(RaidInitial(_raidService.currentSlotsFilled));

  Future<void> joinRaid(String userId) async {
    final currentSlots = _raidService.currentSlotsFilled;
    emit(RaidLoading(currentSlots));
    
    final success = await _raidService.joinRaid(userId);
    
    if (success) {
      emit(RaidSuccess(_raidService.currentSlotsFilled));
    } else {
      emit(RaidFailure(_raidService.currentSlotsFilled, 'Raid is full or you already joined.'));
    }
  }
}
