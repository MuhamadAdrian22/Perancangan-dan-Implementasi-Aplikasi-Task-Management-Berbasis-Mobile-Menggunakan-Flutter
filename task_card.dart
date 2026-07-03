import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/task_cubit.dart';
import '../cubit/task_state.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/task_card.dart';
import 'add_task_page.dart';
import 'edit_task_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Management"),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("Tambah"),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskPage(),
            ),
          );
        },
      ),
      body: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final total = state.tasks.length;
          final selesai =
              state.tasks.where((e) => e.isCompleted).length;
          final belum = total - selesai;
          final persen =
              total == 0 ? 0 : ((selesai / total) * 100).round();

          return Column(
            children: [
              const SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    DashboardCard(
                      title: "Total",
                      total: total,
                      color: Colors.indigo,
                      icon: Icons.list_alt,
                    ),
                    DashboardCard(
                      title: "Selesai",
                      total: selesai,
                      color: Colors.green,
                      icon: Icons.check_circle,
                    ),
                    DashboardCard(
                      title: "Belum",
                      total: belum,
                      color: Colors.orange,
                      icon: Icons.pending_actions,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(15),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Text(
                      "Progress penyelesaian tugas : $persen%",
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: "Cari tugas...",
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (value) {
                    context.read<TaskCubit>().searchTask(value);
                  },
                ),
              ),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () =>
                            context.read<TaskCubit>().showAll(),
                        child: const Text("Semua"),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () =>
                            context.read<TaskCubit>().showCompleted(),
                        child: const Text("Selesai"),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => context
                            .read<TaskCubit>()
                            .showUncompleted(),
                        child: const Text("Belum"),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<TaskCubit>().loadTasks();
                  },
                  child: state.tasks.isEmpty
                      ? ListView(
                          children: const [
                            SizedBox(height: 120),
                            Icon(Icons.assignment,
                                size: 80, color: Colors.grey),
                            SizedBox(height: 10),
                            Center(child: Text("Belum ada tugas")),
                          ],
                        )
                      : ListView.builder(
                          physics:
                              const AlwaysScrollableScrollPhysics(),
                          padding:
                              const EdgeInsets.symmetric(horizontal: 15),
                          itemCount: state.tasks.length,
                          itemBuilder: (context, index) {
                            final task = state.tasks[index];

                           return Card(
  margin: const EdgeInsets.only(bottom: 12),
  child: ListTile(
    leading: Icon(
      task.isCompleted
          ? Icons.check_circle
          : Icons.radio_button_unchecked,
      color: task.isCompleted
          ? Colors.green
          : Colors.orange,
    ),

    title: Text(task.title),

    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(task.description),
        const SizedBox(height: 4),
        Text(
          "Deadline : ${task.deadline}",
          style: const TextStyle(
            color: Colors.red,
            fontSize: 12,
          ),
        ),
      ],
    ),

    trailing: PopupMenuButton<String>(
      onSelected: (value) {
        if (value == "edit") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditTaskPage(task: task),
            ),
          );
        }

        if (value == "delete") {
          context.read<TaskCubit>().deleteTask(task.id!);
        }

        if (value == "done") {
          context.read<TaskCubit>().toggleStatus(task);
        }
      },
      itemBuilder: (_) => [
        const PopupMenuItem(
          value: "done",
          child: Text("Ubah Status"),
        ),
        const PopupMenuItem(
          value: "edit",
          child: Text("Edit"),
        ),
        const PopupMenuItem(
          value: "delete",
          child: Text("Hapus"),
        ),
      ],
    ),

    onTap: () {
      context.read<TaskCubit>().toggleStatus(task);
    },
  ),
);
                          },
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}