import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/feature/punch/presentation/bloc/bloc/punch_bloc.dart';
import 'package:hrms/feature/punch/presentation/widgets/puch_table_header.dart';
import 'package:hrms/feature/punch/presentation/widgets/punch_row.dart';

class PunchTable extends StatelessWidget {
  const PunchTable({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PunchBloc, PunchState>(
      builder: (context, state) {
        if (state.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.data.isEmpty) {
          return const Center(child: Text('No punch records'));
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: 500,
            child: Column(
              children: [
                const PunchTableHeader(),
                const Divider(height: 1),
                ...state.data.map((e) => PunchRow(entity: e)),
              ],
            ),
          ),
        );
      },
    );
  }
}
