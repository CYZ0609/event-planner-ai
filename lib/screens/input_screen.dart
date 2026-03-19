import 'package:flutter/material.dart';
import '../services/image_generation_service.dart';
import '../services/ai_service.dart';
import 'result_screen.dart'; // 注意这里叫 result_screen

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  // 替换成 Event Planner 的 5 个控制器
  final TextEditingController themeController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController budgetController = TextEditingController();
  final TextEditingController participantsController = TextEditingController();

  void generatePlan(String prompt) async {
    // 采用你提供的宠物代码的弹窗逻辑，非常稳！
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()), 
    );

    try {
      // 就算报错，我们在 Service 里也做了拦截，必定会返回假数据，所以必定能走下去
      final image = await ImageGenerationService.generateImage(prompt); 
      final suggestion = await AIService.generateSuggestion(prompt);
      
      if (mounted) {
        Navigator.pop(context); // 关闭加载框
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ResultScreen(image: image, suggestion: suggestion)), 
        );
      }
    } catch (e) {
      if (mounted) Navigator.pop(context);
      debugPrint("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Planner AI'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: themeController, decoration: const InputDecoration(labelText: 'Event Theme')),
            TextField(controller: locationController, decoration: const InputDecoration(labelText: 'Location')),
            TextField(controller: durationController, decoration: const InputDecoration(labelText: 'Duration (hours)')),
            TextField(controller: budgetController, decoration: const InputDecoration(labelText: 'Budget (RM)')),
            TextField(controller: participantsController, decoration: const InputDecoration(labelText: 'Participants')),
            const SizedBox(height: 30),
            MaterialButton(
              color: Colors.blueAccent,
              textColor: Colors.white,
              minWidth: double.infinity,
              height: 50,
              onPressed: () {
                String prompt = "Theme: ${themeController.text}, Location: ${locationController.text}. " 
                                "Duration: ${durationController.text} hours. Budget: RM${budgetController.text}.";
                generatePlan(prompt);
              },
              child: const Text('GENERATE PLAN & POSTER', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}