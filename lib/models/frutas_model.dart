//import 'package:decimal/decimal.dart';

class Frutas{
  final int id;
  final String nombre;
  final String imageUrl;
  final num precio;
  final int existencia;

  Frutas({
    required this.id,
    required this.nombre,
    required this.imageUrl,
    required this.precio,
    required this.existencia
  });

  factory Frutas.fromJson(Map<String, dynamic> json){
    return Frutas(
      id: json['id'] ?? -1,
      nombre: json['nombre'] ?? '',
      imageUrl: json['imageUrl'] ?? 'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg',
      precio: json['precio'] ?? 0,
      existencia: json['existencia'] ?? 0,
    );
  }

  Map<String, dynamic> toMap(){
    return {
      'id': id,
      'nombre': nombre,
      'imageUrl': imageUrl == "https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg" || imageUrl == "" ? null : imageUrl,
      'precio': precio,
      'existencia': existencia
    };
  }
}