import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_aether/features/countdown/presentation/cubit/countdown_cubit.dart';

class CountdownTimerWidget extends StatelessWidget {
  const CountdownTimerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CountdownCubit>(
      create: (_) => CountdownCubit(),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFFFD700).withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFD700).withValues(alpha: 0.1),
              blurRadius: 20,
              spreadRadius: 2,
            )
          ],
        ),
        child: Column(
          children: [
            Text(
              'WORLD BOSS SPAWNS IN',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    letterSpacing: 4,
                    color: const Color(0xFFFFD700),
                  ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<CountdownCubit, CountdownState>(
              builder: (context, state) {
                final d = state.remaining;
                final hours = d.inHours.toString().padLeft(2, '0');
                final minutes = (d.inMinutes % 60).toString().padLeft(2, '0');
                final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
                final deciseconds = ((d.inMilliseconds % 1000) ~/ 100).toString();

                return Text(
                  '$hours:$minutes:$seconds.$deciseconds',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
