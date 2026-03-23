import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // aqui trocamos de tela
      home: const TelaEscolha(),
      // home: const TelaResultado(),
      // home: const TelaEscolha(),
    );
  }
}

// Tela 1
class TelaEscolha extends StatelessWidget {
  const TelaEscolha({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pedra, Papel, Tesoura"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Column(
              children: [
                Image.asset("assets/padrao.png", height: 150),
                const SizedBox(height: 10),
                const Text(
                  "Escolha do APP",
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset("assets/pedra.png", height: 90),
                Image.asset("assets/papel.png", height: 90),
                Image.asset("assets/tesoura.png", height: 90),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Tela 2
class TelaResultado extends StatelessWidget {
  const TelaResultado({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pedra, Papel, Tesoura"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // ESCOLHA DO APP
              Column(
                children: [
                  Image.asset("assets/pedra.png", height: 120),
                  const SizedBox(height: 10),
                  const Text("Escolha do APP"),
                ],
              ),

              const SizedBox(height: 30),

              // SUA ESCOLHA
              Column(
                children: [
                  Image.asset("assets/tesoura.png", height: 120),
                  const SizedBox(height: 10),
                  const Text("Sua Escolha"),
                ],
              ),

              const SizedBox(height: 30),

              // RESULTADO
              Column(
                children: [
                  Image.asset("assets/perder.png", height: 100),
                  const SizedBox(height: 10),
                  const Text(
                    "Você perdeu!",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}