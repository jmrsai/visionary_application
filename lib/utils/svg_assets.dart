import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';

class SvgAssets {
  // Module Icons
  static const sportsIcon = 'assets/svg/sports_icon.svg';
  static const visionIcon = 'assets/svg/vision_icon.svg';
  static const digitalIcon = 'assets/svg/digital_icon.svg';
  
  // Symbol Icons for Tests
  static final leaSymbols = {
    'apple': 'assets/svg/lea_symbols/apple.svg',
    'house': 'assets/svg/lea_symbols/house.svg',
    'circle': 'assets/svg/lea_symbols/circle.svg',
    'square': 'assets/svg/lea_symbols/square.svg',
  };
  
  // Game Elements
  static const targetIcon = 'assets/svg/target.svg';
  static const movingObject = 'assets/svg/moving_object.svg';
}

Widget buildSvgAsset(String path, {double? width, double? height, Color? color}) {
  return SvgPicture.asset(
    path,
    width: width,
    height: height,
    color: color,
  );
}
