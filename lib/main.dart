import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:prueba_intermedia_3_client/models/frutas_model.dart';
import 'package:prueba_intermedia_3_client/widgets/confirm_action_display.dart';
import 'package:prueba_intermedia_3_client/widgets/create_update_form.dart';
import 'package:prueba_intermedia_3_client/widgets/error_display.dart';
import 'package:prueba_intermedia_3_client/widgets/frutas_details.dart';
import 'package:prueba_intermedia_3_client/widgets/frutas_listview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      routerConfig: _router,
    );
  }
}
GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      name: 'home',
      path: '/',
      builder: (context, state) => MyHomePage(title: 'Frutas'),
      routes: <RouteBase> [
        GoRoute(
          name: 'details',
          path: 'details',
          builder: (context, state){
          final Frutas fruta = state.extra as Frutas;
          return FrutasDetailsScreen(fruta: fruta);
          },
          routes: <RouteBase>[
            GoRoute(
              name: 'edit',
              path: '/edit',
              builder: (context, state){
              final Frutas fruta = state.extra as Frutas;
              return CreateUpdateFormScreen(fruta: fruta, editar: true);
              }
            ),
            GoRoute(
              name: 'delete',
              path: '/delete',
              builder: (context, state){
              final Frutas fruta = state.extra as Frutas;
              return ConfirmActionDisplayScreen(fruta: fruta);
              }
            )
          ] 
        ),
        GoRoute(
          name: 'create',
          path: 'create',
          builder: (context, state){
          return CreateUpdateFormScreen(fruta: Frutas(id: 0, nombre: "", imageUrl: "", precio: 0, existencia: 0), editar: false);
          },
        ),
        GoRoute(
              name: 'error',
              path: '/error',
              builder: (context, state){
                String error = state.extra.toString();
                return ErrorDisplayScreen(error: error,);
              }
            ) 
      ]
    ),
  ],
);

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: FrutasListView().build(context, _router)
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _router.goNamed('create');
        },
        tooltip: 'Agregar',
        child: const Icon(Icons.add),
      ),
    );
  }
}
class FrutasDetailsScreen extends StatelessWidget {
  final Frutas fruta;

  const FrutasDetailsScreen({super.key, required this.fruta});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Detalles de Fruta'),
      ),
      body: Center(
        child: 
            FrutasDetails(fruta: fruta, router: _router),
        ),
    );
  }
}
class CreateUpdateFormScreen extends StatelessWidget {
  final Frutas fruta;
  final bool editar;

  const CreateUpdateFormScreen({super.key, required this.fruta, required this.editar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('${editar? 'Editar': 'Agregar'} Fruta'),
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(child: CreateUpdateForm(fruta: fruta, router: _router,),)
          ]
        ),
      ),
    );
  }
}

class ConfirmActionDisplayScreen extends StatelessWidget {
final Frutas fruta;

  const ConfirmActionDisplayScreen({super.key, required this.fruta});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Eliminar Fruta'),
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(child: ConfirmActionDisplay(fruta: fruta, router: _router,).build(context),)
          ]
        ),
      ),
    );
  }
}
class ErrorDisplayScreen extends StatelessWidget {
final String error;

  const ErrorDisplayScreen({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Error'),
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(child: ErrorDisplay(errorDetails: error).build(context),)
          ]
        ),
      ),
    );
  }
}

