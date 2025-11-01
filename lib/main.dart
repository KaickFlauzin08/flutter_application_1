import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String numero = '';
  double pn = 0.0;
  double sn = 0.0;
  String operacao = '';
  double total = 0.0;

  void calcular(String tecla) {
    switch (tecla) {
      case '0':
      case '1':
      case '2':
      case '3':
      case '4':
      case '5':
      case '6':
      case '7':
      case '8':
      case '9':
        setState(() {
          numero += tecla;
          if (numero.contains('.')) {
            double numeroDouble = double.parse(numero);
            numero = numeroDouble.toString();
          } else {
            int numeroInt = int.parse(numero);
            numero = numeroInt.toString();
          }
        });
        break;

      case 'AC':
        setState(() {
          numero = '0';
        });
        break;

      case 'APA':
        setState(() {
          numero = '';
        });
        break;

      case '-':
        setState(() {
          pn = double.parse(numero);
        });
        break;

      case '+':
        setState(() {
          operacao = tecla;
          pn = double.parse(numero);
          numero = '0';
        });
        break;

      case '/':
        setState(() {
          numero += tecla;
        });
        break;

      case 'X':
        setState(() {
          numero += tecla;
        });
        break;

      case '=':
        if (operacao == '+') {
          total = pn + double.parse(numero);
        } else if (operacao == '-') {
          total = pn - double.parse(numero);
        }

        setState(() {
          numero = total.toString();
        });
        
        String resultadoString = total.toString();

        List<String> resultadoPartes = resultadoString.split('.');
        if (int.parse(resultadoPartes[1]) * 1 == 0) {
          setState(() {
            numero = int.parse(resultadoPartes[0]).toString();
          });
        } else {
          numero = total.toString();
        }

        break;

      case '.':
        setState(() {
          numero += tecla;
        });
        break;

      default:
        numero += tecla;
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Center(child: Text('Calculadora'))),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            //linha 1
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [Text(numero, style: TextStyle(fontSize: 60))],
            ),
            //linha 2
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcular('AC'),
                  child: Text('AC', style: TextStyle(fontSize: 30)),
                ),

                Text(''),
                Text(''),

                GestureDetector(
                  onTap: () => calcular('APA'),
                  child: Text('APA', style: TextStyle(fontSize: 30)),
                ),
              ],
            ),

            //linha 3
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcular('7'),
                  child: Text('7', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('8'),
                  child: Text('8', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('9'),
                  child: Text('9', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('/'),
                  child: Text('/', style: TextStyle(fontSize: 30)),
                ),
              ],
            ),

            //linha 4
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcular('4'),
                  child: Text('4', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('5'),
                  child: Text('5', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('6'),
                  child: Text('6', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('X'),
                  child: Text('X', style: TextStyle(fontSize: 30)),
                ),
              ],
            ),

            //linha 5
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcular('1'),
                  child: Text('1', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('2'),
                  child: Text('2', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('3'),
                  child: Text('3', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('-'),
                  child: Text('-', style: TextStyle(fontSize: 30)),
                ),
              ],
            ),
            //linha 6
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcular('0'),
                  child: Text('0', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('.'),
                  child: Text('.', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('='),
                  child: Text('=', style: TextStyle(fontSize: 30)),
                ),
                GestureDetector(
                  onTap: () => calcular('+'),
                  child: Text('+', style: TextStyle(fontSize: 30)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
