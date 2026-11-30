import 'package:flutter/material.dart';
import 'package:isp_ms/presention/models/internet_package_model.dart';

/// Static list of the 8 internet packages displayed in the pricing grid.
class PackagesData {
  PackagesData._();

  static const List<InternetPackageModel> packages = [
    InternetPackageModel(
      nameBn: 'স্টার্টার প্ল্যান',
      nameEn: 'Starter Plan',
      speedMbps: 20,
      priceFormatted: '৳520',
      headerColor: Color(0xFFC46D6E),
    ),
    InternetPackageModel(
      nameBn: 'ইকোনমি প্ল্যান',
      nameEn: 'Economy Plan',
      speedMbps: 35,
      priceFormatted: '৳730',
      headerColor: Color(0xFFB56B6B),
    ),
    InternetPackageModel(
      nameBn: 'লাইট প্ল্যান',
      nameEn: 'Lite Plan',
      speedMbps: 36,
      priceFormatted: '৳840',
      headerColor: Color(0xFFD0756A),
    ),
    InternetPackageModel(
      nameBn: 'বেসিক প্ল্যান',
      nameEn: 'Basic Plan',
      speedMbps: 50,
      priceFormatted: '৳1,050',
      headerColor: Color(0xFFB56B6B),
    ),
    InternetPackageModel(
      nameBn: 'স্ট্যান্ডার্ড প্ল্যান',
      nameEn: 'Standard Plan',
      speedMbps: 60,
      priceFormatted: '৳1,570',
      headerColor: Color(0xFFD66E60),
    ),
    InternetPackageModel(
      nameBn: 'অ্যাডভান্স প্ল্যান',
      nameEn: 'Advance Plan',
      speedMbps: 70,
      priceFormatted: '৳2,100',
      headerColor: Color(0xFFC98B8B),
    ),
    InternetPackageModel(
      nameBn: 'স্মার্ট প্ল্যান',
      nameEn: 'Smart Plan',
      speedMbps: 80,
      priceFormatted: '৳2,625',
      headerColor: Color(0xFFD25B5B),
    ),
    InternetPackageModel(
      nameBn: 'প্রিমিয়াম প্ল্যান',
      nameEn: 'Premium Plan',
      speedMbps: 90,
      priceFormatted: '৳3,150',
      headerColor: Color(0xFFB96E6E),
    ),
    InternetPackageModel(
      nameBn: 'হাই স্পিড প্ল্যান',
      nameEn: 'High Speed Plan',
      speedMbps: 100,
      priceFormatted: '৳3,670',
      headerColor: Color(0xFFCF5F59),
    ),
    InternetPackageModel(
      nameBn: 'আল্ট্রা প্ল্যান',
      nameEn: 'Ultra Plan',
      speedMbps: 110,
      priceFormatted: '৳4,200',
      headerColor: Color(0xFFA8595D),
    ),
    InternetPackageModel(
      nameBn: 'ম্যাক্স প্ল্যান',
      nameEn: 'Max Plan',
      speedMbps: 140,
      priceFormatted: '৳6,300',
      headerColor: Color(0xFFCE6760),
    ),
  ];
}
