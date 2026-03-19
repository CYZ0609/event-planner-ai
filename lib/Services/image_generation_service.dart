import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart';

class ImageGenerationService {
  // 录屏后记得删掉 Key！
  static const String apiKey = ""; 
  static const String apiUrl = "https://router.huggingface.co/hf-inference/models/stabilityai/stable-diffusion-xl-base-1.0";

  static Future<Uint8List> generateImage(String prompt) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'inputs': "Professional event poster, high quality, $prompt",
          'parameters': {
            // 🌟 核心修改：从原本的 512x512 改成瘦长的 2:3 竖向比例
            'width': 512,  // 🌟 保持宽度不爆显存
            'height': 768, // 🌟 把高度调大，让海报变直、变长
            'num_inference_steps': 50,
            'guidance_scale': 7.5,
          },
          'options': {'wait_for_model': true},
        }),
      );

      if (response.statusCode == 200) {
        return response.bodyBytes; 
      } else {
        debugPrint("HF 报错，启用备用图片: ${response.statusCode}");
        return _getFallbackImage();
      }
    } catch (e) {
      debugPrint("网络错误，启用备用图片: $e");
      return _getFallbackImage();
    }
  }

  // 终极护盾：1x1 占位图，确保程序绝对不会卡死
  static Uint8List _getFallbackImage() {
    return Uint8List.fromList([
      137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 
      0, 0, 0, 1, 0, 0, 0, 1, 8, 2, 0, 0, 0, 144, 119, 83, 222, 0, 
      0, 0, 12, 73, 68, 65, 84, 8, 215, 99, 248, 255, 255, 63, 0, 5, 
      254, 2, 254, 220, 204, 89, 231, 0, 0, 0, 0, 73, 69, 78, 68, 174, 66, 96, 130
    ]);
  }
}