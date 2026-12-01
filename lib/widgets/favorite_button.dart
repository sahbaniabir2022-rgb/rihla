import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/destination.dart';
import '../providers/favoris_model.dart';

class FavoriteButton extends StatelessWidget {
  final Destination destination;
  const FavoriteButton({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    // watch : le bouton se reconstruit quand le modèle change
    final estFavori = context.watch<FavorisModel>().estFavori(destination);

    return IconButton(
      icon: Icon(estFavori ? Icons.favorite : Icons.favorite_border),
      color: estFavori ? Colors.red : null,
      tooltip: estFavori ? 'Retirer des favoris' : 'Ajouter aux favoris',
      // read : action ponctuelle
      onPressed: () => context.read<FavorisModel>().basculer(destination),
    );
  }
}