import 'package:flutter/material.dart';
import 'package:meu_app/ui/home_screen.dart';
import 'package:meu_app/ui/login_screen.dart';
//importante a biblioteca dart linguagem do flutter


void main() {
  runApp(const BancoDouroApp());
}

// Widget sem estado, ou seja: ele não muda depois de desenhado na tela
// Exemplo: a logo de um app, ele não muda sozinho é sempre igual.
class BancoDouroApp extends StatelessWidget{
    const BancoDouroApp({super.key});

  @override
  Widget build(BuildContext context) {
    //contêiner raiz de um app, gerencio tema, navegação e rotas etc..
//se eu coloco const no materialApp: eu torno ele constante, mas o conteúdo
//dentro dele não é 100% constante.
    return  MaterialApp(
      routes: {
        "login": (context) => const LoginScreen(),
        "home": (context) => HomeScreen(),
      },
     initialRoute: "login",
    );
  }
}