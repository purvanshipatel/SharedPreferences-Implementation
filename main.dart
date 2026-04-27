import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SharedPrefPage(),
    );
  }
}

class SharedPrefPage extends StatefulWidget {
  const SharedPrefPage({super.key});

  @override
  State<SharedPrefPage> createState() => _SharedPrefPageState();
}

class _SharedPrefPageState extends State<SharedPrefPage> {
  final TextEditingController controller = TextEditingController();
  String savedValue = "No data found";

  // Save Data
  Future<void> saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("data", controller.text);

    setState(() {
      savedValue = controller.text;
    });
  }

  // Retrieve Data
  Future<void> getData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("data");

    setState(() {
      savedValue = data ?? "No data found";
    });
  }

  // Remove Data
  Future<void> removeData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("data");

    setState(() {
      savedValue = "No data found";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SharedPreferences - Purvanshi Patel"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Enter Data",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: saveData,
                  child: const Text("Save"),
                ),
                ElevatedButton(
                  onPressed: getData,
                  child: const Text("Get"),
                ),
                ElevatedButton(
                  onPressed: removeData,
                  child: const Text("Remove"),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Stored Value:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              savedValue,
              style: const TextStyle(fontSize: 20, color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}