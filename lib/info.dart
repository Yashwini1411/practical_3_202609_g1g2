
import 'package:flutter/material.dart';

class Info extends StatelessWidget {
  final String bmi;
  const Info({super.key, required this.bmi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text('BMI Info'),
        backgroundColor: Colors.amber,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
              Text(
                'Body mass index (BMI) is a value derived from the mass (weight)'
                    'and height of a person. \n\nThe BMI is defined as the body mass'
                    'divided by the square of the body height, and is expressed in units'
                    'of kg/m², resulting from mass in kilograms(kg) and height'
                    'metres(m)',
              ),

              Table(
                border: TableBorder.all(color: Colors.orangeAccent),
                children: const [
                  TableRow(
                    children: [
                      TableCell(
                        child: Text(
                          'BMI Value',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),

                      TableCell(
                        child: Text(
                          'Classification',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),

                  TableRow(
                    children: [
                      TableCell(
                        child: Center(child: Text('below 18.5')),
                      ),
                      TableCell(
                        child: Center(child: Text('Underweight')),
                      ),
                    ],
                  ),

                  TableRow(
                    children: [
                      TableCell(
                        child: Center(child: Text('18.5 - 24.9')),
                      ),
                      TableCell(
                        child: Center(child: Text('Normal')),
                      ),
                    ],
                  ),

                  TableRow(
                    children: [
                      TableCell(
                        child: Center(child: Text('Above 24.9')),
                      ),
                      TableCell(
                        child: Center(child: Text('Overweight')),
                      ),
                    ],
                  ),
                ],
              ),

              bmi == ''? Text('Please enter your weight and height')
                  : Text('Your Body Mass Index (BMI) is $bmi'),
              Expanded(child: SizedBox()),
              ElevatedButton(onPressed: (){
                Navigator.pop(context);
                },
                  child: Text('Back')),
            ],
          ),
        ),
      ),
    );
  }
}
