import 'package:flutter/material.dart';

void main() {
  runApp(const MinhasNotasApp());
}

class MinhasNotasApp extends StatelessWidget {
  const MinhasNotasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Minhas Notas",
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _disciplinaController = TextEditingController();
  final _nota1Controller = TextEditingController();
  final _nota2Controller = TextEditingController();

  List<Map<String, dynamic>> disciplinas = [];

  double calcularMedia(double n1, double n2) {
    return (n1 + n2) / 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Minhas Notas"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _disciplinaController,
              decoration: const InputDecoration(
                labelText: "Disciplina",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _nota1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nota 1",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _nota2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nota 2",
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                String nome = _disciplinaController.text;
                double n1 = double.tryParse(_nota1Controller.text) ?? 0.0;
                double n2 = double.tryParse(_nota2Controller.text) ?? 0.0;

                double media = calcularMedia(n1, n2);
                bool aprovado = media >= 6;

                setState(() {
                  disciplinas.add({
                    "nome": nome,
                    "media": media,
                    "aprovado": aprovado,
                  });
                });

                _disciplinaController.clear();
                _nota1Controller.clear();
                _nota2Controller.clear();
              },
              child: const Text("Calcular e Adicionar"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: disciplinas.length,
                itemBuilder: (context, index) {
                  final item = disciplinas[index];
                  return Card(
                    child: ListTile(
                      title: Text(item["nome"]),
                      subtitle: Text(
                        "Média: ${item["media"].toStringAsFixed(2)}",
                      ),
                      trailing: Icon(
                        item["aprovado"]
                            ? Icons.check_circle
                            : Icons.cancel,
                        color: item["aprovado"] ? Colors.green : Colors.red,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
