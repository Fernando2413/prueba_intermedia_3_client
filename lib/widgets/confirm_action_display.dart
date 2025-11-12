import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:prueba_intermedia_3_client/models/frutas_model.dart';
import 'package:prueba_intermedia_3_client/services/frutas_api_service.dart';

class ConfirmActionDisplay {
  final Frutas fruta;
  final GoRouter router;

  const ConfirmActionDisplay({required this.fruta, required this.router});
  Widget build(BuildContext context){
    return Center(
      child: SizedBox(
        height: 250,
        child: Card( 
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          color: Colors.green[100],
          child: Column(
            children: [
              Container(
                padding: EdgeInsetsGeometry.all(8),
                alignment: AlignmentGeometry.topCenter,
                decoration: BoxDecoration(
                  color: Colors.green[500],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12), 
                    topRight: Radius.circular(12)
                  ), 
                ),
                child: Text('Confirmar Acción', style: TextStyle(fontWeight: FontWeight.bold),),
              ),
              Padding(padding: EdgeInsetsGeometry.all(8)),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('¿Estas seguro de querer borrar este registro?:'),
                      Padding(padding: EdgeInsetsGeometry.all(8)),
                      Text('Nombre: ${fruta.nombre}'),
                      Text('Precio: ${fruta.precio}'),
                      Text('Existencias: ${fruta.existencia}'),
                      Padding(padding: EdgeInsetsGeometry.all(8)),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () async {
                              bool success = await ApiService().deleteRecord(fruta);
                              if(success && context.mounted){
                                ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Operación completada Correctamente'))
                                );
                                router.goNamed('home');
                              }
                            },
                          child: const Text('Si'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              router.goNamed('home');
                            },
                            child: const Text('No'),
                          ),
                        ],
                      )  
                    ]
                  ),
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}