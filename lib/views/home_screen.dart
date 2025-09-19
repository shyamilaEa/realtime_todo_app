import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/auth_view_model.dart';
import '../view_models/shared_task_view_model.dart';
import '../view_models/task_view_model.dart';
import '../widgets/task_item_widget.dart';
import 'add_edit_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    final authVM = Provider.of<AuthViewModel>(context, listen: false);
    Provider.of<TaskViewModel>(context, listen: false).fetchTasks(authVM.user!.uid);
    Provider.of<SharedTaskViewModel>(context, listen: false).fetchSharedTasks(authVM.user!.uid);
  }

  @override
  Widget build(BuildContext context) {
    final authVM = Provider.of<AuthViewModel>(context);
    final taskVM = Provider.of<TaskViewModel>(context);
    final sharedVM = Provider.of<SharedTaskViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange.shade200,
        elevation: 0,
        title: const Text('My Tasks', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.black),
            onPressed: () async {
              await authVM.logout();
            },
          )
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.deepOrange,
          labelColor: Colors.deepOrange,
          unselectedLabelColor: Colors.black54,
          tabs: const [
            Tab(text: 'MyTodo'),
            Tab(text: 'SharedTodo'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          taskVM.tasks.isEmpty
              ? const Center(child: Text('No tasks yet.', style: TextStyle(fontSize: 18)))
              : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: taskVM.tasks.length,
            itemBuilder: (_, index) {
              final task = taskVM.tasks[index];
              return TaskItemWidget(
                task: task,
                onEdit: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => AddEditTaskScreen(task: task))),
                onDelete: () => taskVM.deleteTask(task),
              );
            },
          ),
          sharedVM.sharedTasks.isEmpty
              ? const Center(child: Text('No shared tasks yet.', style: TextStyle(fontSize: 18)))
              : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sharedVM.sharedTasks.length,
            itemBuilder: (_, index) {
              final task = sharedVM.sharedTasks[index];
              return TaskItemWidget(
                task: task,
                onEdit: () async {
                  task.description += " (edited)";
                  await sharedVM.updateSharedTask(task);
                },
                onDelete: () {},
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrange,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const AddEditTaskScreen())),
      ),
      backgroundColor: Colors.orange.shade50,
    );
  }
}
