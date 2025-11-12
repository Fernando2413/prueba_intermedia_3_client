import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:prueba_intermedia_3_client/models/frutas_model.dart';
import 'package:prueba_intermedia_3_client/services/frutas_api_service.dart';

class CreateUpdateForm extends StatefulWidget{
  final Frutas fruta;
  final GoRouter router;
  const CreateUpdateForm({super.key, required this.fruta, required this.router});

  @override
  CreateUpdateFormState createState() {
    return CreateUpdateFormState(fruta: fruta, router: router);
  }
}

class CreateUpdateFormState extends State<CreateUpdateForm>{
  final Frutas fruta;
  final GoRouter router;
  final _formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final urlController = TextEditingController();
  final precioController = TextEditingController();
  final existenciasController = TextEditingController();

  CreateUpdateFormState({required this.fruta, required this.router});
  @override
  void initState() {
    super.initState();
    nombreController.text = fruta.nombre;
    urlController.text =  fruta.imageUrl == "https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg" ? "" : fruta.imageUrl;
    precioController.text = fruta.precio.toString() == "0" ? "" : fruta.precio.toString();
    existenciasController.text = fruta.existencia.toString() == "0" ? "" : fruta.existencia.toString();
  }
  @override
  Widget build(BuildContext context){
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Text('Nombre:'),
          TextFormField(
            controller: nombreController,
            maxLength: 300,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Ingrese un Nombre';
              }
              return null;
            },
          ),
          Text('URL de Imagen:'),
          TextFormField(
            controller: urlController,
            maxLength: 300,
            validator: (value) {
              return null;
            },
          ),
          Text('Precio:'),
          TextFormField(
            controller: precioController,
            maxLength: 19,
            validator: (value) {
              if (value == null || value.isEmpty || num.tryParse(value) == null || num.parse(value) < 0) {
                return 'Ingrese un valor monetario valido';
              }
              return null;
            },
          ),
          Text('Existencias:'),
          TextFormField(
            controller: existenciasController,
            validator: (value) {
              if (value == null || value.isEmpty || int.tryParse(value) == null || int.parse(value) < 0) {
                return 'Ingrese un numero valido';
              }
              return null;
            },
          ),
          ElevatedButton(
            onPressed: () async {
              bool success;
              if (_formKey.currentState!.validate()) {
                 success = await ApiService().createUpdateRecord(
                  Frutas(
                    id: fruta.id, 
                    nombre: nombreController.text, 
                    imageUrl: urlController.text, 
                    precio: num.parse(precioController.text), 
                    existencia: int.parse(existenciasController.text)
                  )
                );
                if(success && context.mounted){
                  ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Operación completada Correctamente'))
                  );
                  router.goNamed('home');
                }
                else{
                  router.goNamed('error', extra: ApiService().exceptionDetails);
                }
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}