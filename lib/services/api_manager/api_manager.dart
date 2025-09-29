
import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart'as http;
import '../models/album.dart';
class ApiManager{
   String _baseUrl = "https://jsonplaceholder.typicode.com/albums/1";
 Future<Album?> fetchAlbum()async{
   final response = await http.get(Uri.parse(_baseUrl));
   if(response.statusCode == 200){
        log("request success");
   }else {
log("failed");
   }
   return null;
 }
}