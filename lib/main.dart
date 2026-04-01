import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double valorMensal = 0.0;
  int meses = 0;
  double taxa = 0.0;

  double totalSemJuros = 0.0;
  double totalComJuros = 0.0;

  String resultado = "Resultado";

  void calcular() {
    setState(() {
      totalSemJuros = valorMensal * meses;

      totalComJuros = 0;
      for (int i = 0; i < meses; i++) {
        totalComJuros = (totalComJuros + valorMensal) * (1 + taxa / 100);
      }

      resultado =
          "Sem juros: R\$ ${totalSemJuros.toStringAsFixed(2)}\n"
          "Com juros: R\$ ${totalComJuros.toStringAsFixed(2)}";
    });

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Resultado"),
          content: Text(resultado),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  double parseDouble(String value) {
    value = value.replaceAll(',', '.');
    return double.tryParse(value) ?? 0;
  }

  InputDecoration customInput(String label) {
    return InputDecoration(
      hintText: label,
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFFDADEE1),

        appBar: AppBar(
          title: const Text(
            "Simulador de Investimentos",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF319531), 
        ),

        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Investimento mensal",
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 20),

                TextField(
                  decoration: customInput("Valor mensal (R\$)"),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    valorMensal = parseDouble(value);
                  },
                ),

                const SizedBox(height: 20),

                TextField(
                  decoration: customInput("Número de meses"),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    meses = int.tryParse(value) ?? 0;
                  },
                ),

                const SizedBox(height: 20),

                TextField(
                  decoration: customInput("Taxa de juros ao mês (%)"),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    taxa = parseDouble(value);
                  },
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: calcular,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF319531), 
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Simular"),
                ),

                const SizedBox(height: 20),

                Text(
                  "Valor total sem juros: R\$ ${totalSemJuros.toStringAsFixed(2)}",
                ),
                Text(
                  "Valor total com juros compostos: R\$ ${totalComJuros.toStringAsFixed(2)}",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
