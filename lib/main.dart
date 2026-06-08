import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AttendanceApp(),
    ));

class AttendanceApp extends StatefulWidget {
  const AttendanceApp({super.key});

  @override
  State<AttendanceApp> createState() => _AttendanceAppState();
}

class _AttendanceAppState extends State<AttendanceApp> {
  String _status = "Chưa thực hiện chấm công";
  bool _isAuthenticating = false;

  // Hàm xử lý chấm công
  Future<void> _processAttendance(String type) async {
    setState(() => _isAuthenticating = true); // Chuyển sang trạng thái chờ quét

    // Giả lập thời gian quét vân tay
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      _isAuthenticating = false;
      String time = DateFormat('HH:mm:ss - dd/MM/yyyy').format(DateTime.now());
      _status = "Đã $type lúc: $time";
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Chấm công $type thành công!"),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hệ Thống Chấm Công"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: _isAuthenticating
              ? _buildScanningUI() // Giao diện khi đang quét
              : _buildMainUI(),    // Giao diện chính
        ),
      ),
    );
  }

  // Giao diện khi đang đợi quét
  Widget _buildScanningUI() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.fingerprint, size: 100, color: Colors.blueAccent),
        SizedBox(height: 20),
        Text("Đang quét vân tay...", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        CircularProgressIndicator(),
      ],
    );
  }

  // Giao diện chính
  Widget _buildMainUI() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(_status, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 50),
        SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton.icon(
            onPressed: () => _processAttendance("Vào"),
            icon: const Icon(Icons.login),
            label: const Text("CHẤM CÔNG VÀO", style: TextStyle(fontSize: 16)),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, foregroundColor: Colors.white),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton.icon(
            onPressed: () => _processAttendance("Ra"),
            icon: const Icon(Icons.logout),
            label: const Text("CHẤM CÔNG RA", style: TextStyle(fontSize: 16)),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
          ),
        ),
      ],
    );
  }
}