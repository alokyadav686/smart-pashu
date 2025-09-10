import 'dart:io';
import 'package:cattle_app/app/data/cattle_analytics_model.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart' as dio;

class CattleAnalyticsController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  Rx<File?> uploadedImageFile = Rx<File?>(null);
  RxBool isAnalyzing = false.obs;
  RxString error = ''.obs;
  Rx<Prediction?> result = Rx<Prediction?>(null);

  final String cattlePredictionUrl = 'https://cattle-classification-1.onrender.com/predict/';

  Future<void> pickImage(ImageSource source) async {
    error.value = '';
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 80,
      maxWidth: 1000,
    );
    if (pickedFile != null) {
      uploadedImageFile.value = File(pickedFile.path);
      await analyzeImage();
    } else {
      error.value = "No image selected";
    }
  }

  Future<void> analyzeImage() async {
    final file = uploadedImageFile.value;
    if (file == null) return;
    isAnalyzing.value = true;
    error.value = '';
    result.value = null;
    try {
      var dioClient = dio.Dio();
      dio.FormData formData = dio.FormData.fromMap({
        'file': await dio.MultipartFile.fromFile(file.path, filename: file.path.split('/').last),
      });
      final response = await dioClient.post(
        cattlePredictionUrl,
        data: formData,
        options: dio.Options(
          headers: {
            'accept': 'application/json',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );
      if (response.statusCode == 200 && response.data != null) {
        final model = CattleAnalyticsModel.fromJson(response.data);
        if (model.predictions.isNotEmpty) {
          result.value = model.predictions.first;
        } else {
          error.value = 'No breed prediction found';
        }
      } else {
        error.value = 'Invalid response from server';
      }
    } catch (e) {
      error.value = 'Error analyzing image';
    }
    isAnalyzing.value = false;
  }

  void clearImage() {
    uploadedImageFile.value = null;
    result.value = null;
    error.value = '';
  }
}
