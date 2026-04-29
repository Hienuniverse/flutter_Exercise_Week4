import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

//Hàm tính giai thừa chạy ở Isolate riêng
BigInt calculateFactorial(int n) {
  BigInt result = BigInt.one;
  for (int i = 1; i <= n; i++) {
    result *= BigInt.from(i);
  }
  return result;
}

class IsolatePage extends StatefulWidget {
  @override
  _IsolatePageState createState() => _IsolatePageState();
}

class _IsolatePageState extends State<IsolatePage> {
  bool _isLoading = false;
  String _result = "";

  void _startTask() async {
    setState(() { _isLoading = true; });
    // Dùng compute để không làm treo UI 
    final res = await compute(calculateFactorial, 30000); 
    setState(() {
      _isLoading = false;
      _result = "Done! (Result is too large to display fully)";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _isLoading 
          ? CircularProgressIndicator() // Progress loading 
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: _startTask, child: Text("Calculate 30,000!")),
                Text(_result),
              ],
            ),
      ),
    );
  }
}