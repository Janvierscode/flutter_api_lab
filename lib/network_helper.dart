import 'dart:convert';

import 'package:flutter_api_lab/post_model.dart';
import 'package:http/http.dart' as http;

const String base_url = 'https://jsonplaceholder.typicode.com';

class NetworkHelper {
  Future<List<Post>> fetchPosts() async {
    final url = Uri.parse('${base_url}/post');
  try{  final response = await http.get(url).timeout(const Duration(seconds: 10));

  if (response.statusCode == 200) {
    List jsonResponse = jsonDecode(response.body);
    final data = jsonResponse.map((post) => Post.fromJson(post)).toList();
    return data;
  }
  else {
    throw Exception('Failed to load posts');
  }}
      catch(e){
        throw Exception('Failed to load posts: $e');
      }
  }
}
