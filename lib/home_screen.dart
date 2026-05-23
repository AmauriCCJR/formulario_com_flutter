import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ============================Variaveis e funções================================================
  String _exibirDados = '';
  bool _verSenha = false; // o _ antes da variavel é para deixar ela "local" apenas dentro da classe
  TextEditingController _nomeController = TextEditingController(); //Controller é como se fosse o value do elemento
  TextEditingController _emailController = TextEditingController(); //Controller é como se fosse o value do elemento
  TextEditingController _senhaController = TextEditingController(); //Controller é como se fosse o value do elemento

  //Metodos para exibir dados na tela

  void exibirDados() {
    //Da um "F5" na tela, recarregando os elementos
    setState(() {
      //\n basicamente pula uma linha
      _exibirDados =
          '\n Nome: ${_nomeController.text}\n Email: ${_emailController.text}\n Senha: ${_senhaController.text}';
    });
  }

  //=============================Fim================================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Formulário")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(8),
        child: Form(
          child: Column(
            children: [
              Text("Usando formulário e recuperando dados"),
              SizedBox(height: 20),
              TextFormField(
                controller: _nomeController, //value
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Nome',
                  filled: true, //Aceitar colocar cor de fundo
                  fillColor: const Color.fromARGB(255, 136, 215, 255),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefix: Icon(Icons.person),
                  suffix: Icon(Icons.check_circle),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _emailController, //value
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Email',
                  filled: true,
                  fillColor: const Color.fromARGB(255, 136, 215, 255),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefix: Icon(Icons.email),
                  suffix: Icon(Icons.check_circle),
                ),
              ),

              SizedBox(height: 20),

              TextFormField(
                controller: _senhaController, //value
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Senha',
                  filled: true,
                  fillColor: const Color.fromARGB(255, 135, 215, 255),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefix: Icon(Icons.lock),
                  suffix: IconButton(
                    onPressed: () => setState(() => _verSenha = !_verSenha),
                    icon: Icon(_verSenha ?  Icons.visibility : Icons.visibility_off),
                  ),
                ),
                obscureText: _verSenha,
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 40,
                width: double.infinity,
                child: ElevatedButton(onPressed: exibirDados, child: Text("Entrar")),
              ),

              SizedBox(height: 20),
              Text("Dados do formulário"),
              Text(_exibirDados)
            ],
          ),
        ),
      ),
    );
  }
}
