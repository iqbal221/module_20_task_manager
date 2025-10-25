import 'package:assignment_taskmanager_module_20/data/controllers/cancelled_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/task_manager_inheritedwidget.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/task_card.dart';
import 'package:flutter/material.dart';

class CancelledTaskScreen extends StatefulWidget {
  const CancelledTaskScreen({super.key});

  @override
  State<CancelledTaskScreen> createState() => _CancelledTaskScreenState();
}

class _CancelledTaskScreenState extends State<CancelledTaskScreen> {
  late CancelledTaskController cancelledTaskController;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Avoid reinitializing when widget rebuilds
    if (!_initialized) {
      cancelledTaskController = TaskManagerInheritedwidget.of(
        context,
      )!.cancelledTaskController;

      cancelledTaskController.getCancelledTaskList();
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
                listenable: cancelledTaskController,
                builder: (context, child) {
                  return Visibility(
                    visible:
                        cancelledTaskController.cancelledTaskInProgress ==
                        false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: ListView.separated(
                      itemCount:
                          cancelledTaskController.cancelledTaskList.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          taskModel:
                              cancelledTaskController.cancelledTaskList[index],
                          refreshParent: () {
                            cancelledTaskController.getCancelledTaskList();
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
