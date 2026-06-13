import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../manager/colleges_cubit/colleges_cubit.dart';
import '../../manager/colleges_cubit/colleges_states.dart';
import 'college_item_card.dart';

class CollegesTab extends StatefulWidget {
  const CollegesTab({super.key, required this.universityId});
  final int universityId;

  @override
  State<CollegesTab> createState() => _CollegesTabState();
}

class _CollegesTabState extends State<CollegesTab> {
  int? _expandedIndex;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CollegesCubit, CollegesState>(
      builder: (context, state) {
        if (state is CollegesLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is CollegesError) {
          return Center(child: Text(state.error));
        }
        if (state is CollegesSuccess) {
          return ListView.separated(
            padding: const EdgeInsets.all(16.0),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.colleges.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final item = state.colleges[index];
              return CollegeCard(
                collegeModel: item,
                icon: Icons.school_outlined,
                isExpanded: _expandedIndex == index,
                onTap: () {
                  setState(() {
                    _expandedIndex =
                    _expandedIndex == index ? null : index;
                  });
                },
              );
            },
          );
        }
        return const SizedBox();
      },
    );
  }
}