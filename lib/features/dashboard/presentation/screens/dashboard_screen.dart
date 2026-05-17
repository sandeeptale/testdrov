import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:project_aether/features/countdown/presentation/widgets/countdown_timer_widget.dart';
import 'package:project_aether/features/raid/presentation/widgets/raid_panel.dart';
import 'package:project_aether/features/chat/presentation/widgets/chat_box.dart';
import 'package:project_aether/features/raid/presentation/cubit/raid_cubit.dart';
import 'package:project_aether/features/raid/domain/services/raid_service.dart';
import 'package:project_aether/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:project_aether/features/chat/data/repositories/chat_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RaidCubit>(
          create: (context) => RaidCubit(RaidService()), // In a real app, inject this properly
        ),
        BlocProvider<ChatCubit>(
          create: (context) => ChatCubit(ChatRepository(FirebaseFirestore.instance)),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('PROJECT AETHER'),
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              CountdownTimerWidget(),
              SizedBox(height: 16),
              RaidPanel(),
              SizedBox(height: 16),
              Expanded(
                child: ChatBox(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
