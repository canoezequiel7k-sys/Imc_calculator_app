import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class ImcResultScreen extends StatelessWidget {
  final double height;
  final int weight;
  const ImcResultScreen({super.key, required this.height, required this.weight});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: toolbarResult(),
      body: bodyResult(context),
    );
  }

  Padding bodyResult(BuildContext context) {
    //Calculos matematicos del imc
    double ficedHeight = height/100;
    double imcResult = weight/(ficedHeight*ficedHeight);
    //Texto de finalizar
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Tu resultado", style: TextStyle(
            fontSize: 38,
            color: Colors.white,
            fontWeight: FontWeight.bold
          )
          ,),
          //Medio
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 32, bottom: 32),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(16)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(getTitleByImc(imcResult),
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: getColorByImc(imcResult))), 
                    Text(imcResult.toStringAsFixed(2),
                    style: TextStyle(
                      fontSize: 76,
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
                    Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Text(getDescriptionByImc(imcResult),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w400,
                        color: Colors.white),
                        textAlign: TextAlign.center,),
                    )
                  ],
                ),
              ),
            ),
          ),
          //Boton de finalizar
          SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(onPressed: (){
              Navigator.pop(context);
            },style: ButtonStyle(
                  shape: WidgetStateProperty.all(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8))),
                  backgroundColor: WidgetStateProperty.all(AppColors.primary)),
                  child: Text("Finalizar", style: TextStyles.bodyText,)),
          )
        ],
      ),
    );
  }



  Color getColorByImc(double imcResult) {
    return switch(imcResult){
      < 18.5 => Colors.blue, //IMC BAJO
      < 24.9 => Colors.green, //IMC NORMAL
      < 29.99 => Colors.orange, //Sobrepeso
      _ => Colors.red //Obesidad
    };
  }

  AppBar toolbarResult() {
    return AppBar(
      title: Text("Resultado"),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    );
  }
}

  String getTitleByImc(double imcResult){
    return switch(imcResult){
      < 18.5 => "Imc bajo",
      < 24.9 => "Imc Normal",
      < 29.99 => "Sobrepeso",
      _ => "Obesidad"
    };
  }

  String getDescriptionByImc(double imcResult){
    return switch(imcResult){
      < 18.5 => "Tu peso esta por debajo de lo recomendado.",
      < 24.9 => "Tu peso esta en el rango de lo recomendado",
      < 29.99 => "Tienes sobrepeso, cuida tu alimentacion.",
      _ => "Tienes obesidad. Consulta a un profesional de la salud."
    };
  }