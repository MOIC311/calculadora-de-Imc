import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class Heightselector extends StatefulWidget {
  final double selectedHeight;
  final Function(double) onHeightChange;
  const Heightselector({super.key,required this.selectedHeight, required this.onHeightChange});

  @override
  State<Heightselector> createState() => _HeightselectorState();
}
//BARRA DE ALTURA DEL USUARIO 
class _HeightselectorState extends State<Heightselector> {
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16,right: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top:8.0),
              child: Text("Altura".toUpperCase(), style: TextStyles.bodyText),
            ),
            Text(
              "${widget.selectedHeight.toStringAsFixed(0)} cm",
              style: TextStyle(
                color: Colors.white,
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ), //tosytingasfixed convierte a string mostrando los decimales indicados
            Slider(
              value: widget.selectedHeight,
              onChanged: (newHeight) {
                widget.onHeightChange(newHeight);
              },
              min: 150,
              max: 220,
              divisions: 70,
              label:
                 " ${widget.selectedHeight.toStringAsFixed(0)} cm", //crea un tipo boton que indica la altura en la que se posiciona
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
