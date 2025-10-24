import 'package:flutter/material.dart';

class AspectRatioPage extends StatelessWidget {
  const AspectRatioPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(title: const Text('Ejemplo AspectRatio')),
      backgroundColor: Colors.purple[900],
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.04,
          ),
          child: Column(
            children: [
              Card(
                color: Colors.purple[100],
                child: Padding(
                  padding: EdgeInsets.all(width * 0.03),
                  child: Column(
                    children: [
                      Text('16/9', style: TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.045)),
                      AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.purple, width: 2),
                          ),
                          child: Image.asset(
                            'assets/img/fondito.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: height * 0.03),
              Card(
                color: Colors.purple[50],
                child: Padding(
                  padding: EdgeInsets.all(width * 0.03),
                  child: Column(
                    children: [
                      Text('4/3', style: TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.045)),
                      AspectRatio(
                        aspectRatio: 4 / 3,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.purple, width: 2),
                          ),
                          child: Image.asset(
                            'assets/img/fondito.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: height * 0.03),
              Card(
                color: Colors.purple[200],
                child: Padding(
                  padding: EdgeInsets.all(width * 0.03),
                  child: Column(
                    children: [
                      Text('1/1', style: TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.045)),
                      AspectRatio(
                        aspectRatio: 1 / 1,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.purple, width: 2),
                          ),
                          child: Image.asset(
                            'assets/img/fondito.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
