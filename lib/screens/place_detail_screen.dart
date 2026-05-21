import 'package:flutter/material.dart';
import '../models/place.dart';
import '../widgets/action_button.dart';

class PlaceDetailScreen extends StatelessWidget {
  final Place place;

  const PlaceDetailScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [_buildHeroImage(), _buildContent()],
        ),
      ),
    );
  }

  Widget _buildHeroImage() {
    return SizedBox(
      width: double.infinity,
      height: 220,
      child: Image.asset(place.imagePath, fit: BoxFit.cover),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleRow(),
          const SizedBox(height: 4),
          _buildSubtitle(),
          const SizedBox(height: 20),
          _buildActionButtons(),
          const SizedBox(height: 20),
          _buildDescription(),
        ],
      ),
    );
  }

  Widget _buildTitleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            place.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        Row(
          children: [
            const Icon(Icons.star, color: Colors.red, size: 20),
            const SizedBox(width: 4),
            Text(
              '${place.rating}',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSubtitle() {
    return Text(
      place.location,
      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ActionButton(icon: Icons.phone, label: 'LLAMAR', onTap: () {}),
        ActionButton(icon: Icons.near_me, label: 'RUTA', onTap: () {}),
        ActionButton(icon: Icons.share, label: 'COMPARTIR', onTap: () {}),
      ],
    );
  }

  Widget _buildDescription() {
    return Text(
      place.description,
      style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.5),
    );
  }
}
