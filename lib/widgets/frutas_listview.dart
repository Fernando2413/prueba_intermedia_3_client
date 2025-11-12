import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:prueba_intermedia_3_client/models/frutas_model.dart';
import 'package:prueba_intermedia_3_client/services/frutas_api_service.dart';
import 'package:prueba_intermedia_3_client/widgets/error_display.dart';

class FrutasListView {

  Widget build(BuildContext context, GoRouter router){
    return FutureBuilder<List<Frutas>>(
      future: ApiService().getResponse(),
      builder: (context, snapshot){
        if(snapshot.connectionState == ConnectionState.waiting){
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator()
            ]
          );
        } 
        
        else if (snapshot.hasError) {
          return Center(
            child: ErrorDisplay(errorDetails: snapshot.error.toString()).build(context)
          );
        } 
        
        else if (snapshot.hasData){
          return SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index){
                    final item = snapshot.data![index];
                    return GestureDetector(
                      onTap: () {
                        router.pushNamed('details', extra: item);
                      },
                      child: Card(
                        color: Colors.blue[100],
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 64,
                              child: AspectRatio(
                                aspectRatio: 16/9,
                                child: NetworkImageBuilder().build(context, item.imageUrl),
                            ),
                            ),
                            const SizedBox(width: 8),
                            Text(item.nombre, overflow: TextOverflow.ellipsis, )
                          ]
                        )
                      )
                    );
                  },
                ) 
              ]   
            )    
          );  
        }
        else {
          return Center(child: Text('No se encontraron objetos'));
        }
      },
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
      fit: BoxFit.cover,
    );
  }
}
