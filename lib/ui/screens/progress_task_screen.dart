import 'package:assignment_taskmanager_module_20/data/controllers/progress_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/task_manager_inheritedwidget.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/task_card.dart';
import 'package:flutter/material.dart';

class ProgressTaskScreen extends StatefulWidget {
  const ProgressTaskScreen({super.key});

  @override
  State<ProgressTaskScreen> createState() => _ProgressTaskScreenState();
}

class _ProgressTaskScreenState extends State<ProgressTaskScreen> {
  late ProgressTaskController progressTaskController;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Avoid reinitializing when widget rebuilds
    if (!_initialized) {
      progressTaskController = TaskManagerInheritedwidget.of(
        context,
      )!.progressTaskController;

      progressTaskController.getProgressTaskList();
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Expanded(
              child: ListenableBuilder(
                listenable: progressTaskController,
                builder: (context, child) {
                  return Visibility(
                    visible:
                        progressTaskController.progressTaskInProgress == false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: ListView.separated(
                      itemCount: progressTaskController.progressTaskList.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          taskModel:
                              progressTaskController.progressTaskList[index],
                          refreshParent: () {
                            progressTaskController.getProgressTaskList();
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
