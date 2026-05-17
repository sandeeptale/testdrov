import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_aether/features/raid/presentation/cubit/raid_cubit.dart';


class RaidPanel extends StatelessWidget {
  const RaidPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: BlocConsumer<RaidCubit, RaidState>(
        listener: (context, state) {
          if (state is RaidFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.redAccent,
              ),
            );
          } else if (state is RaidSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Successfully joined the raid!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
        builder: (context, state) {
          int slotsFilled = 0;
          bool isLoading = false;
          
          if (state is RaidInitial) slotsFilled = state.slotsFilled;
          if (state is RaidLoading) {
            slotsFilled = state.slotsFilled;
            isLoading = true;
          }
          if (state is RaidSuccess) slotsFilled = state.slotsFilled;
          if (state is RaidFailure) slotsFilled = state.slotsFilled;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'GEO RAID: THE AWAKENING',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.group, color: Colors.white70),
                  const SizedBox(width: 8),
                  Text(
                    '$slotsFilled / 15 SLOTS',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFD700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: isLoading || slotsFilled >= 15
                    ? null
                    : () {
                        // In a real app, get real user ID from Auth.
                        final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
                        context.read<RaidCubit>().joinRaid(userId);
                      },
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('JOIN RAID'),
              ),
            ],
          );
        },
      ),
    );
  }
}
