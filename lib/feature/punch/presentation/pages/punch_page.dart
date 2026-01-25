import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/feature/punch/presentation/bloc/bloc/punch_bloc.dart';
import 'package:hrms/feature/punch/presentation/widgets/puch_header.dart';
import 'package:hrms/feature/punch/presentation/widgets/puch_table_header.dart';
import 'package:hrms/feature/punch/presentation/widgets/punch_row.dart';
import 'package:hrms/feature/punch/presentation/widgets/punch_table.dart';

class Punchpage extends StatefulWidget {
  const Punchpage({super.key});

  @override
  State<Punchpage> createState() => _PunchpageState();
}

class _PunchpageState extends State<Punchpage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<PunchBloc>().add(LoadPunches());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: PunchHeader()),
          const SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(child: PunchTable()),
          ),
        ],
      ),
    );
  }
}
