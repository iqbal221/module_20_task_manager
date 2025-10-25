import 'package:assignment_taskmanager_module_20/data/controllers/new_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/task_manager_inheritedwidget.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/add_new_task.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/task_card.dart';
import 'package:assignment_taskmanager_module_20/ui/widgets/task_count_status_card.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  static const String name = "/dashboard";

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late NewTaskController newTaskController;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Avoid reinitializing when widget rebuilds
    if (!_initialized) {
      newTaskController = TaskManagerInheritedwidget.of(
        context,
      )!.newTaskController;

      newTaskController.getNewTaskList();
      newTaskController.getStatusCount();
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final newTaskController = TaskManagerInheritedwidget.of(
      context,
    )!.newTaskController;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 16),
            SizedBox(
              height: 90,
              child: ListenableBuilder(
                listenable: newTaskController,
                builder: (context, child) {
                  return Visibility(
                    visible: newTaskController.statusCountInProgress == false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: Visibility(
                      visible: newTaskController.statusCountInProgress == false,
                      replacement: Center(child: CircularProgressIndicator()),
                      child: ListView.separated(
                        itemCount: newTaskController.statusCountList.length,
                        scrollDirection: Axis.horizontal,

                        itemBuilder: (context, index) {
                          return TaskCountByStatusCard(
                            title:
                                newTaskController.statusCountList[index].status,
                            count:
                                newTaskController.statusCountList[index].count,
                          );
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(width: 4);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: newTaskController,
                builder: (context, child) {
                  return Visibility(
                    visible: newTaskController.newTaskInProgress == false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: ListView.separated(
                      itemCount: newTaskController.newTaskList.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          taskModel: newTaskController.newTaskList[index],
                          refreshParent: () {
                            newTaskController.getNewTaskList();
                          },
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 12);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _onTapAddNewTask();
        },
        child: Icon(Icons.add),
      ),
    );
  }

  void _onTapAddNewTask() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddNewTaskScreen()),
    );
  }
}
