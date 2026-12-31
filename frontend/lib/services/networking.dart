import 'package:http/http.dart' as http;

const baseurl = String.fromEnvironment('EASYCEPH_API', defaultValue: '');

Future<String> uploadCephImage(imageBytes, String filename,
    String originalImageWidth, String originalImageHeight) async {
  final request = http.MultipartRequest('POST', Uri.parse('$baseurl/predict'));
  request.files.add(http.MultipartFile.fromBytes('file', imageBytes,
      filename: 'input.png'));
  final response = await http.Response.fromStream(await request.send());
  if (response.statusCode != 200) {
    throw StateError('Prediction request failed (${response.statusCode})');
  }
  return response.body;
}
