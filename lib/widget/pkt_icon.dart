import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pocketo/widget/extension/icon_extension.dart';

enum PktIcons {
  foods,
  plus,
  transport,
  shopping,
  expense,
  income,
  drinks,
  calendar,
  edit,
  arrowLeftRound,
  unknown;

  // ฟังก์ชันสําหรับแปลง String -> Enum PktIcons
  static PktIcons fromString(String? name) {
    if (name == null) return PktIcons.unknown;

    // แปลงอักษรเป็นพิมพ์เล็กทั้งหมดเพื่อป้องกันปัญหาพิมพ์ผิด (เช่น Food -> food)
    final normalizedName = name.trim().toLowerCase();

    // ใช้ firstWhere เพื่อค้นหา Enum ที่มีชื่อตรงกัน
    return PktIcons.values.firstWhere(
      (e) => e.name == normalizedName,
      orElse: () => PktIcons.unknown, // ถ้าไม่เจอ ให้คืนค่าเป็น unknown
    );
  }
}

class PktIcon extends StatelessWidget {
  const PktIcon({
    super.key,
    required this.icon,
    this.size = 24,
    this.color,
    this.gradient,
  });

  // ⭐ เพิ่มตรงนี้: Factory สำหรับเรียกใช้งานด้วยชื่อ String (เช่น category_name)
  factory PktIcon.fromName({
    Key? key,
    required String? name,
    double size = 24,
    Color? color,
    Gradient? gradient,
  }) {
    return PktIcon(
      key: key,
      icon: PktIcons.fromString(name), // แปลงชื่อตรงนี้เลย
      size: size,
      color: color,
      gradient: gradient,
    );
  }

  final PktIcons icon;
  final double size;
  final Color? color;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final svg = SvgPicture.asset(
      icon.assetPath,
      colorFilter: ColorFilter.mode(color ?? Colors.white, BlendMode.srcIn),
    );

    return Container(
      child: Center(
        child: Container(
          width: size,
          height: size,
          child: gradient == null
              ? svg
              : ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) {
                    return gradient!.createShader(bounds);
                  },
                  child: svg,
                ),
        ),
      ),
    );
  }
}
