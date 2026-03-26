import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: InterestScreen(),
    );
  }
}

class InterestScreen extends StatefulWidget {
  @override
  _InterestScreenState createState() => _InterestScreenState();
}

class _InterestScreenState extends State<InterestScreen> {
  final TextEditingController moneyController = TextEditingController();
  final TextEditingController rateController = TextEditingController();

  String result = "";

  void calculateYears() {
    double rate = double.tryParse(rateController.text) ?? 0;

    if (rate <= 0) {
      setState(() {
        result = "Vui lòng nhập lãi suất hợp lệ";
      });
      return;
    }

    double r = rate / 100;
    double years = log(2) / log(1 + r);

    setState(() {
      result = "Số năm: ${years.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: AppBar(
        title: Text("Máy tính lãi suất"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: isLandscape
            ? Row(
          children: [
            Expanded(child: buildInputCard()),
            SizedBox(width: 16),
            Expanded(child: buildResultCard()),
          ],
        )
            : Column(
          children: [
            buildInputCard(),
            SizedBox(height: 16),
            buildResultCard(),
          ],
        ),
      ),
    );
  }

  // 🎯 CARD NHẬP LIỆU
  Widget buildInputCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildTextField("Số tiền", moneyController),
            SizedBox(height: 16),
            buildTextField("Lãi hàng năm (%)", rateController),
          ],
        ),
      ),
    );
  }

  // 🎯 CARD KẾT QUẢ
  Widget buildResultCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Số năm để tiền tăng gấp đôi",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),

            SizedBox(height: 12),

            // 🔹 Nút căn trái
            ElevatedButton.icon(
              onPressed: calculateYears,
              icon: Icon(Icons.calculate),
              label: Text("Tính toán"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),

            SizedBox(height: 24),

            // 🔹 Kết quả căn giữa
            Center(
              child: Text(
                result,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🎯 TEXTFIELD ĐẸP
  Widget buildTextField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        prefixIcon: Icon(Icons.attach_money),
      ),
    );
  }
}