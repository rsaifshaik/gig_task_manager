import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        String? selectedDateFilter;
        bool? selectedCompleted;

        if (state is TasksLoaded) {
          selectedDateFilter = state.filterDateCategory;
          selectedCompleted = state.filterCompleted;
        }

        final isAllSelected = selectedDateFilter == null && selectedCompleted == null;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildChip(
                context: context,
                label: 'All',
                isSelected: isAllSelected,
                color: AppColors.primary,
                onTap: () {
                  context.read<TaskBloc>().add(const FilterTasksEvent());
                },
              ),
              const SizedBox(width: 8),
              _buildChip(
                context: context,
                label: 'Today',
                isSelected: selectedDateFilter == 'Today',
                color: AppColors.blue,
                onTap: () {
                  context.read<TaskBloc>().add(
                    FilterTasksEvent(
                      dateCategory: 'Today',
                      isCompleted: selectedCompleted,
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              _buildChip(
                context: context,
                label: 'Tomorrow',
                isSelected: selectedDateFilter == 'Tomorrow',
                color: AppColors.orange,
                onTap: () {
                  context.read<TaskBloc>().add(
                    FilterTasksEvent(
                      dateCategory: 'Tomorrow',
                      isCompleted: selectedCompleted,
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              _buildChip(
                context: context,
                label: 'This Week',
                isSelected: selectedDateFilter == 'This week',
                color: AppColors.purple,
                onTap: () {
                  context.read<TaskBloc>().add(
                    FilterTasksEvent(
                      dateCategory: 'This week',
                      isCompleted: selectedCompleted,
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              _buildChip(
                context: context,
                label: 'Completed',
                isSelected: selectedCompleted == true,
                color: AppColors.green,
                onTap: () {
                  context.read<TaskBloc>().add(
                    FilterTasksEvent(
                      dateCategory: selectedDateFilter,
                      isCompleted: selectedCompleted == true ? null : true,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChip({
    required BuildContext context,
    required String label,
    required bool isSelected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}