import 'package:flutter/material.dart';

//class: MOLDE para criar objetos | Statellwidget diz que essa tela não muda sozinha
class LoginScreen extends StatelessWidget {
  //É o nome do Widget | é uma etiqueta de identificação
  //super.key é como um RG - server para identificar ela caso existam outras parecidas
  const LoginScreen({super.key});
  //"Vou reescrever um metodos que já existem na classe pai (StatelessWidget)"
  @override
  //Build é o arquiteto | Widget é o tipo de dado que oflutter desenha
  //TUDO é widget | context é o "mapa" do app, que indica onde essa tela está
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset("assets/images/banner.png"),
          Align(
            alignment: AlignmentGeometry.bottomLeft,
            child: Image.asset("assets/images/stars.png"),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
            //sempre o eixo principal é vertical, sempre o mainAxisAlignment diz como você que distribuir 
            // os widgets nesse eixo, CENTRO DA VERTICAL
            mainAxisAlignment: MainAxisAlignment.center,
          
             crossAxisAlignment: CrossAxisAlignment.stretch,
            //eixo horizontal/transversal
            children: <Widget>[
              const SizedBox(height: 128,),
              Image.asset("assets/images/logo.png",
              width: 160,
              height: 120,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 35),
                  const Text("Sistema de Gestão de Contas ",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 32)
                  ),
                  TextFormField(
                    decoration: const InputDecoration(
                      label: Text("E-mail"),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      label: Text("Senha"),
                    ),
                  ),
                  const SizedBox(height: 35),
                ],
              ),
              ElevatedButton(
                onPressed: (){
                  Navigator.pushReplacementNamed(context, "home");
                }, 
                style: const ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                  Color(0xFFFFA902)
                  ),
                ),
                child: const Text("Entrar",
                style: TextStyle(color: Colors.black),
                ),
                )
            ],
          ),
              ),
        ],
      )
    );
  }
}
