import 'package:flutter/material.dart';
import 'dart:typed_data';

class ResultScreen extends StatelessWidget {
  final Uint8List image; 
  final Map<String, dynamic> suggestion; // 新增：接收策划案

  const ResultScreen({super.key, required this.image, required this.suggestion});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        title: Text(suggestion['title'] ?? 'Event AI Results'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Center(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.memory(
                    image, 
                    // 🌟 核心修改：不要撑满全屏宽度，固定宽度为 300，图片就会显得又瘦又长
                    width: 300, 
                    // 🌟 fit 换成 contain，保持原图比例不被裁剪
                    fit: BoxFit.contain, 
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 100), 
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildSection("📅 Schedule", suggestion['schedule']),
            _buildSection("📢 Marketing", suggestion['marketing']),
            _buildSection("✅ Checklist", suggestion['checklist']),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, dynamic content) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blueAccent)),
            const SizedBox(height: 8),
            if (content is List)
              ...content.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("• ", style: TextStyle(fontWeight: FontWeight.bold)),
                    Expanded(child: Text(item.toString())),
                  ],
                ),
              ))
            else
              Text(content?.toString() ?? "No data provided."),
          ],
        ),
      ),
    );
  }
}