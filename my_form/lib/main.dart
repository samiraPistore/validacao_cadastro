import 'package:flutter/material.dart';
import 'package:my_form/pages/home_page.dart';
import 'package:my_form/pages/perfil_page.dart';
import 'package:my_form/providers/user_provider.dart';
import 'package:my_form/routes/app_routes.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (ctx) => UserProvider(), child: MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        AppRoutes.cadastro: (ctx) => HomePage(),
        AppRoutes.perfil: (ctx) => PerfilPage()
      }
    );
  }
}
