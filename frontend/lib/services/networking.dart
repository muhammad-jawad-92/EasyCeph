import 'dart:convert';

import 'package:http/http.dart' as http;

const baseurl = 'https://example.invalid';

Future<String> uploadCephImage(imageBytes, String filename,
    String originalImageWidth, String originalImageHeight) async {
  print("nnnnnnnnnnnnnnnnnn");
  var request = http.MultipartRequest('POST', Uri.parse(baseurl + '/predict'));
  request.files.add(http.MultipartFile.fromBytes(
    'file',
    imageBytes,
    filename: filename,
  ));

  request.headers.addAll(<String, String>{
    'Content-Type': 'application/json; charset=UTF-8',
    "Access-Control-Allow-Origin": "*",

  });

  request.fields.addAll({
    "originalImageWidth": originalImageWidth,
    "originalImageHeight": originalImageHeight,
  });
  http.StreamedResponse res;

  res = await request.send();
  // new code has no error handling or if conditions as errors are handled by the future builder
  var coordinates = (await http.Response.fromStream(res)).body;
  print(coordinates);
  return coordinates;

  // below code has error handling

  // try {
  //   res = await request.send();
  // } on Exception catch (e) {
  //   return "error";
  // }
  //
  // if (res.statusCode == 200) {
  //   var coordinates = (await http.Response.fromStream(res)).body;
  //   print(coordinates);
  //   return coordinates;
  // } else if (res.statusCode == 401) {
  //   // logoutProcedure();
  //   return "error";
  // } else {
  //   return "error";
  // }
  return "error";
}
