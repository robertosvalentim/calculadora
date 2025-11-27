import 'package:calculadora/botao.dart';
import 'package:flutter/material.dart';

void main() => runApp(CalcIndex());

class CalcIndex extends StatefulWidget {
  const CalcIndex({super.key});

  @override
  State<CalcIndex> createState() => _CalcIndexState();
}

class _CalcIndexState extends State<CalcIndex> {
  String tela = '';
  var matrizBotoes = [
    ['7', '8', '9', '/'],
    ['4', '5', '6', '*'],
    ['1', '2', '3', '.'],
    ['+', '0', '-', '='],
    ['Clear'],
  ];
  bool contemOperador = false;
  bool contemNumero = false;

  void clear() {
    setState(() {
      tela = '';
      contemOperador = false;
      contemNumero = false;
    });
  }

  void inserirTexto(String texto) {
    setState(() {
      if (texto == 'Clear') {
        clear();
      } else if (texto == '=') {
        String expressao = tela.replaceAll('=', '');
        var result = calcular(expressao);
        tela = result.toStringAsFixed(2);
        contemOperador = false;
      } else if (!['+', '-', '*', '/'].contains(texto)) {
        tela += texto;
        contemNumero = true;
      } else if (!contemOperador) {
        //Só aceita um operador por vez
        contemOperador = ['+', '-', '*', '/'].contains(texto);
        tela += texto;
      }
    });
  }

  double calcular(String texto) {
    if (texto.contains('+')) {
      var aux = texto.split('+');
      if (aux.length > 1) {
        var num1 = double.parse(aux[0]);
        var num2 = double.parse(aux[1]);

        return num1 + num2;
      }
    } else if (texto.contains('-')) {
      var aux = texto.split('-');
      if (aux.length > 1) {
        var num1 = double.parse(aux[0]);
        var num2 = double.parse(aux[1]);

        return num1 - num2;
      }
    } else if (texto.contains('*')) {
      var aux = texto.split('*');
      if (aux.length > 1) {
        var num1 = double.parse(aux[0]);
        var num2 = double.parse(aux[1]);

        return num1 * num2;
      }
    } else if (texto.contains('/')) {
      var aux = texto.split('/');
      if (aux.length > 1) {
        var num1 = double.parse(aux[0]);
        var num2 = double.parse(aux[1]);

        return num1 / num2;
      }
    }
    return 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color(0xff0D0D0D),
        textTheme: TextTheme(bodyLarge: TextStyle(color: Colors.white)),
        fontFamily: 'JetBrains Mono', // opcional, mas deixa mais tech
      ),
      home: Scaffold(
        appBar: AppBar(title: Text('Calculadora')),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
              ),
              margin: EdgeInsets.all(12),
              child: Text(
                tela,
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w300,
                  color: Colors.greenAccent, // destaque minimalista
                ),
              ),
            ),

            for (int i = 0; i < matrizBotoes.length; i++)
              Row(
                children: [
                  for (int x = 0; x < matrizBotoes[i].length; x++)
                    Expanded(
                      child: Botao(
                        titulo: matrizBotoes[i][x].toString(),
                        exec: inserirTexto,
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
