import 'package:flutter/material.dart';
import 'models/place.dart';
import 'screens/place_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PlaceDetailScreen(
        place: Place(
          name: 'Balón de Fuego',
          location: 'Cancha de baloncesto',
          rating: 41,
          imagePath: 'assets/images/baloncesto.jpeg',
          description:
              'Este balón en llamas simboliza la intensidad del baloncesto, '
              'con fuego brillante que resalta cada dribling y cada lanzamiento. '
              'La imagen captura el momento de máxima energía en la cancha, '
              'donde la pasión, la velocidad y el espectáculo se unen en un '
              'balón ardiente listo para anotar.',
        ),
      ),
    );
  }
}
