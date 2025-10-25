import 'package:assignment_taskmanager_module_20/data/controllers/completed_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/task_manager_inheritedwidget.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/task_card.dart';
import 'package:flutter/material.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
  late CompletedTaskController completedTaskController;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Avoid reinitializing when widget rebuilds
    if (!_initialized) {
      completedTaskController = TaskManagerInheritedwidget.of(
        context,
      )!.completedTaskController;

      completedTaskController.getCompletedTaskList();
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    completedTaskController = TaskManagerInheritedwidget.of(
      context,
    )!.completedTaskController;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Expanded(
              child: ListenableBuilder(
                listenable: completedTaskController,
                builder: (context, child) {
                  return Visibility(
                    visible:
                        completedTaskController.completedTaskInProgress ==
                        false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: ListView.separated(
                      itemCount:
                          completedTaskController.completedTaskList.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          taskModel:
                              completedTaskController.completedTaskList[index],
                          refreshParent: () {
                            completedTaskController.getCompletedTaskList();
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
    );
  }
}
