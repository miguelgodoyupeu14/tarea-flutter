import 'package:flutter/material.dart';

class ExpandedFlexiblePage extends StatelessWidget {
  const ExpandedFlexiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.deepOrange[900],
      appBar: AppBar(
        title: const Text('Ejemplo Expanded & Flexible'),
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Container(
          width: width * 0.8,
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.04,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Barra de progreso', style: TextStyle(fontSize: width * 0.05, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: height * 0.02),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      height: 40,
                      color: Colors.green,
                      child: const Center(
                        child: Text('75%', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: 40,
                      color: Colors.grey,
                      child: const Center(
                        child: Text('25%', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.04),
              Row(
                children: [
                  Flexible(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.deepOrange[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          const Text('Flexible', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                          const SizedBox(height: 8),
                          Image.asset('assets/img/fondito.png', width: width * 0.2, height: height * 0.08, fit: BoxFit.cover),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Flexible(
                    flex: 1,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.deepOrange[500],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Column(
                        children: [
                          Text('Flexible', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                          SizedBox(height: 8),
                          Text('Contenido\nadaptable', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
