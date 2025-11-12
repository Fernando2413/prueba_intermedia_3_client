import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:prueba_intermedia_3_client/models/frutas_model.dart';
import 'package:prueba_intermedia_3_client/services/frutas_api_service.dart';

class FrutasDetails extends StatefulWidget {
  final Frutas fruta;
  final GoRouter router;

  const FrutasDetails({super.key, required this.fruta, required this.router});

  @override
  FrutasDetailsAddReduce createState(){
    return FrutasDetailsAddReduce(fruta: fruta, router: router);
  }
}

class FrutasDetailsAddReduce extends State<FrutasDetails>{
  final Frutas fruta;
  final GoRouter router;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController aumentarReducirController = TextEditingController();

  FrutasDetailsAddReduce({required this.fruta, required this.router});

  @override
  void initState() {
    super.initState();
    aumentarReducirController.text = "0";
  }

  @override
  Widget build(BuildContext context){
    return SingleChildScrollView(
      child: Column(
        children: [
          Title(
            color: Colors.black, 
            child: Text(
              fruta.nombre, 
              style: TextStyle(
                fontWeight: FontWeight.bold, 
                fontSize: 24,
              )
            )
          ),
          AspectRatio(
            aspectRatio: 16/9,
              child: Image.network( 
              errorBuilder: (context, error, stacktrace){
                return NetworkImageBuilder().build(context, fruta.imageUrl);
              },
              fruta.imageUrl,
              fit: BoxFit.contain,
            ),
          ),
          Text('Precio: ${fruta.precio}'),
          Text('Existencias: ${fruta.existencia}'),
          Padding(padding: EdgeInsetsGeometry.all(8)),

          Form(
            key: _formKey,
            child: Container(
            padding: EdgeInsetsGeometry.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.blue[100],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      'Aumentar/Reducir:',
                      softWrap: true,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                    Padding(padding: EdgeInsetsGeometry.all(8)),
                    Expanded(
                      child: TextFormField(
                        controller: aumentarReducirController,
                        validator: (value) {
                          if (value == null || value.isEmpty || int.tryParse(value) == null) {
                            return 'Ingrese un numero entero';
                          }
                          if((fruta.existencia + int.parse(value)) < 0){
                            return 'Existencias no pueden ser negativas';
                          }
                          return null;
                        },

                        keyboardType: TextInputType.number,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(RegExp(r'^-?\d*')),
                        ],
                      ), 
                    )
                  ],
                ),
                ElevatedButton(
                  onPressed: () async {
                    bool success;
                    if (_formKey.currentState!.validate()) {
                      int nuevaExistencia = fruta.existencia + int.parse(aumentarReducirController.text);
                         success = await ApiService().createUpdateRecord(
                          Frutas(
                            id: fruta.id, 
                            nombre: fruta.nombre, 
                            imageUrl: fruta.imageUrl, 
                            precio: fruta.precio, 
                            existencia: nuevaExistencia
                          )
                        );
                          if(success && context.mounted){
                            ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Operación completada Correctamente'))
                            );
                            router.goNamed('home');
                          }
                    }
                  }, 
                  child: Text('Guardar')
                ),
              ],
            ),
          ),
          ),
          Padding(padding: EdgeInsetsGeometry.all(8)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {router.goNamed('edit', extra: fruta);}, 
                child: Text('Editar')
              ),
              ElevatedButton(
                onPressed: () {router.goNamed('delete', extra: fruta);}, 
                child: Text('Eliminar')
              ),
            ],
          ),
        ],
      )
    );
  }
}

class NetworkImageBuilder {
  
  Widget build(BuildContext context, String src){
    return Image.network(
      errorBuilder: (context, error, stacktrace){
        return NetworkImageBuilder().build(context, "https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg");
      },                                  
      src,
      fit: BoxFit.contain,
    );
  }
}
