import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MaterialApp(home: BuscaCep()));
}

class BuscaCep extends StatefulWidget {
  const BuscaCep({super.key});

  @override
  State<BuscaCep> createState() => _BuscaCepState();
}

class _BuscaCepState extends State<BuscaCep> {
  String resultado = "";
  final TextEditingController cepController = TextEditingController();

  Future<void> buscarCep() async {
    final cep = cepController.text.trim();
    final response = await http.get(
      Uri.parse('https://viacep.com.br/ws/$cep/json/'),
    );

    if (response.statusCode == 200) {
      final dados = jsonDecode(response.body);
      setState(() {
        resultado =
            "${dados["logradouro"]} - ${dados["bairro"]} - ${dados["localidade"]}";
      });
    } else {
      throw Exception('Failed to load data: {response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Busca")),
      body: Column(
        children: <Widget>[
          TextField(
            controller: cepController,
            decoration: InputDecoration(labelText: "Digite seu CEP"),
          ),
          ElevatedButton(onPressed: buscarCep, child: Text("Buscar")),
          Text(resultado, style: TextStyle(fontSize: 20, color: Colors.red)),
        ],
      ),
    );
  }
}
