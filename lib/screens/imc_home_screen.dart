import 'package:flutter/material.dart';
import 'package:imc_calculator/components/gender_selector.dart';
import 'package:imc_calculator/components/height_selector.dart';
import 'package:imc_calculator/components/number_selector.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';
import 'package:imc_calculator/screens/imc_result_screen.dart';
//stateless = No varia, no cambia y es estatico.
//Stateful = Varia, cambia y es dinamico
class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

//Una clase privada
class _ImcHomeScreenState extends State<ImcHomeScreen> {
  int selectedAge = 18;
  int selectedWeight = 80;
  double selectedHeight = 160;
  @override

  Widget build(BuildContext context) {
    return Column(
      children: [

        GenderSelector(),
        HeightSelector(selectedHeight: selectedHeight, onHeightChange: (newHeight){
          setState(() {
            selectedHeight = newHeight;
          });
        },),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            //CAJA PESO
            Expanded(
              child: NumberSelector(
                title: "PESO",
                value: selectedWeight,
                //incrementa el valor
                onIncrement: () {
                  setState(() {
                    selectedWeight++;});},
                //decrementa el valor
                onDecrement: (){
                  setState(() {
                    selectedWeight--;});}
            )
            ),
            SizedBox(width: 16),
            //CAJA EDAD
            Expanded(
              child: NumberSelector(
                title: "EDAD",
                value: selectedAge,
                //incrementa el valor
                onIncrement: () {
                  setState(() {
                    selectedAge++;});},
                //decrementa el valor
                onDecrement: (){
                  setState(() {
                    selectedAge--;});}))
          ],),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                MaterialPageRoute(
                  builder: (context) => ImcResultScreen(
                    height: selectedHeight,
                    weight: selectedWeight,
                  )));
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all(RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8))),
                  backgroundColor: WidgetStateProperty.all(AppColors.primary)),
                child: Text("Calcular", style: TextStyles.bodyText))),
        )
      ],
    );
  }
}