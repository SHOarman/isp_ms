import 'package:flutter/material.dart';

/// Data model representing a single internet package card.
class InternetPackageModel {
  final String nameBn;
  final String nameEn;
  final int speedMbps;
  final String priceFormatted;
  final Color headerColor;

  const InternetPackageModel({
    required this.nameBn,
    required this.nameEn,
    required this.speedMbps,
    required this.priceFormatted,
    required this.headerColor,
  });

  String title(bool isBn) => isBn ? nameBn : nameEn;
}
