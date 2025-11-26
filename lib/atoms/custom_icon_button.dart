import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class CustomIconButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? iconColor;

  const CustomIconButton({
    Key? key,
    required this.icon,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: iconColor ?? AppColors.primary),
      label: Text(
        text,
        style: TextStyle(color: AppColors.primary, fontSize: 16),
      ),
      style: OutlinedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.accent.withOpacity(0.1),
        side: BorderSide(color: AppColors.primary.withOpacity(0.3)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        minimumSize: Size(double.infinity, 48),
      ),
    );
  }
}