import 'package:flutter/material.dart';

class Botao extends StatelessWidget {
  final String titulo;
  final void Function(String) exec;

  const Botao({required this.titulo, required this.exec, super.key});

  @override
  Widget build(BuildContext context) {
    bool isAction = ['+', '-', '*', '/', '='].contains(titulo);
    bool isClear = titulo == "Clear";

    return Container(
      margin: EdgeInsets.all(6),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.all(18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          backgroundColor: isClear
              ? Colors.redAccent.withOpacity(.8)
              : isAction
              ? Colors.blueAccent.withOpacity(.7)
              : Colors.white.withOpacity(.1),
        ),
        onPressed: () => exec(titulo),
        child: Text(
          titulo,
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.w300,
          ),
        ),
      ),
    );
  }
}
