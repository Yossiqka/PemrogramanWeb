import 'package:flutter/material.dart';

class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key});

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _suka = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _suka ? Icons.favorite : Icons.favorite_border,
        color: _suka ? Colors.red : null,
      ),
      onPressed: () {
        setState(() {
          _suka = !_suka;
        });
      },
    );
  }
}
