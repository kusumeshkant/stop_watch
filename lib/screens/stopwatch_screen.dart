import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/stopwatch_controller.dart';

class StopwatchScreen extends StatelessWidget {
  StopwatchScreen({super.key});

  final StopwatchController controller = Get.put(StopwatchController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stopwatch')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Spacer(),
            Obx(() => Text(
                  controller.elapsedTime.value,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                )),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Obx(() => ElevatedButton(
                      onPressed: controller.startStop,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: controller.isRunning.value
                            ? Colors.redAccent
                            : Colors.green,
                      ),
                      child: Text(
                        controller.isRunning.value ? 'Stop' : 'Start',
                        style: const TextStyle(fontSize: 18),
                      ),
                    )),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: controller.addLap,
                  child: const Text('Lap', style: TextStyle(fontSize: 18)),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: controller.reset,
                  child: const Text('Reset', style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Divider(),
            Expanded(
              child: Obx(() => ListView.builder(
                    itemCount: controller.laps.length,
                    itemBuilder: (context, index) {
                      final lap = controller.laps[index];
                      return ListTile(
                        leading: Text('Lap ${controller.laps.length - index}'),
                        trailing: Text(lap),
                      );
                    },
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
