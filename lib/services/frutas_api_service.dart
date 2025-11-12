import 'package:dio/dio.dart';
import '/models/frutas_model.dart';

class ApiService{
  String exceptionDetails = "";

  Future<List<Frutas>> getResponse() async{
    try{
      List<dynamic> responseData;
      Response response = await Dio().get('http://10.0.2.2:3500/api/frutas/');
      if(response.statusCode == 200){
        responseData = response.data['body'];
      }
      else{
        responseData = List.empty();
      }
      return responseData.map((json) => Frutas.fromJson(json)).toList();
    }
    catch(e){
      throw Exception('$e');
    }
  }

  Future<bool> createUpdateRecord(Frutas fruta) async {
    try{
      await Dio().post('http://10.0.2.2:3500/api/frutas/', data: fruta.toMap());
      return true;
    }
    catch(e){
      exceptionDetails = e.toString();
      return false;
    }
  }

  Future<bool> deleteRecord(Frutas fruta) async{
    try{
      await Dio().put('http://10.0.2.2:3500/api/frutas/', data: fruta.toMap());
      return true;
    }
    catch(e){
      exceptionDetails = e.toString();
      return false;
    }
  }
}