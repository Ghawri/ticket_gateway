
import 'dart:ui';

import 'package:flutter/material.dart';

class BannerModel {
  final String image;
  final String title;
  final String time;
  final String genere;
  final String rating;
  final String language;
  final String description;
  final VoidCallback onTap;

  BannerModel({
    required this.image,
    required this.title,
    required this.time,
    required this.genere,
    required this.rating,
    required this.language,
    required this.description,
    required this.onTap,
  });
}
