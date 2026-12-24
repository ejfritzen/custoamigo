import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Dark green photo background used by the public (signed-out) screens.
class BrandBackground extends StatelessWidget {
  const BrandBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            color: AppColors.forest,
            image: DecorationImage(
              image: AssetImage('assets/header_bg.png'),
              fit: BoxFit.cover,
              filterQuality: FilterQuality.medium,
              colorFilter: ColorFilter.mode(Color(0xCC14421E), BlendMode.srcOver),
            ),
          ),
          child: child,
        ),
      );
}

/// Round photo of Cacau (the mascot) with the lime ring used in the app icon.
class CacauAvatar extends StatelessWidget {
  const CacauAvatar({super.key, this.size = 56});
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(size * 0.04),
        decoration: const BoxDecoration(color: AppColors.lime, shape: BoxShape.circle),
        child: const ClipOval(
          child: Image(image: AssetImage('assets/cacau.jpg'), fit: BoxFit.cover),
        ),
      );
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key});

  @override
  Widget build(BuildContext context) => const Row(
        children: [
          CacauAvatar(size: 60),
          SizedBox(width: 14),
          Text('CustoAmigo',
              style: TextStyle(
                  color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
        ],
      );
}
