import 'dart:isolate';
import 'dart:async';
import 'dart:math';

void worker(SendPort mainSendPort) {
  Timer.periodic(Duration(seconds: 1), (timer) {
    int num = Random().nextInt(20);
    mainSendPort.send(num); // Gửi số mỗi giây 
  });
}

void main() async {
  ReceivePort receivePort = ReceivePort();
  await Isolate.spawn(worker, receivePort.sendPort);

  int totalSum = 0;
  receivePort.listen((message) {
    if (message is int) {
      totalSum += message;
      print("Received: $message | Total Sum: $totalSum");

      if (totalSum > 100) { 
        print("Sum exceeds 100. Stopping...");
        Isolate.exit();
      }
    }
  });
}