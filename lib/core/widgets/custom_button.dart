import 'package:flutter/material.dart';
import 'package:medicine_reminder/core/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final ButtonType type;
  final ButtonSize size;
  final IconData? icon;
  final bool isFullWidth;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsets? padding;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.icon,
    this.isFullWidth = true,
    this.isOutlined = false,
    this.backgroundColor,
    this.textColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = !isDisabled && !isLoading && onPressed != null;
    
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: _getHeight(),
      child: isOutlined
          ? OutlinedButton(
              onPressed: isEnabled ? onPressed : null,
              style: OutlinedButton.styleFrom(
                foregroundColor: _getTextColor(context),
                side: BorderSide(
                  color: _getBackgroundColor(context),
                  width: 1.5,
                ),
                padding: padding ?? _getPadding(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _buildChild(context),
            )
          : ElevatedButton(
              onPressed: isEnabled ? onPressed : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _getBackgroundColor(context),
                foregroundColor: _getTextColor(context),
                disabledBackgroundColor: AppColors.grey300,
                disabledForegroundColor: AppColors.grey500,
                padding: padding ?? _getPadding(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: type == ButtonType.primary ? 2 : 0,
              ),
              child: _buildChild(context),
            ),
    );
  }

  Widget _buildChild(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: _getTextColor(context),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: _getIconSize(),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: _getTextStyle(context),
          ),
        ],
      );
    }

    return Text(
      text,
      style: _getTextStyle(context),
    );
  }

  double _getHeight() {
    switch (size) {
      case ButtonSize.small:
        return 36;
      case ButtonSize.medium:
        return 48;
      case ButtonSize.large:
        return 56;
    }
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case ButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case ButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
      case ButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
    }
  }

  double _getIconSize() {
    switch (size) {
      case ButtonSize.small:
        return 16;
      case ButtonSize.medium:
        return 20;
      case ButtonSize.large:
        return 24;
    }
  }

  TextStyle _getTextStyle(BuildContext context) {
    TextStyle baseStyle;
    switch (size) {
      case ButtonSize.small:
        baseStyle = Theme.of(context).textTheme.labelLarge ?? const TextStyle();
        break;
      case ButtonSize.medium:
        baseStyle = Theme.of(context).textTheme.bodyLarge ?? const TextStyle();
        break;
      case ButtonSize.large:
        baseStyle = Theme.of(context).textTheme.headlineSmall ?? const TextStyle();
        break;
    }
    return baseStyle.copyWith(
      fontWeight: FontWeight.w600,
      fontSize: size == ButtonSize.small ? 12 : size == ButtonSize.medium ? 14 : 16,
    );
  }

  Color _getBackgroundColor(BuildContext context) {
    if (backgroundColor != null) return backgroundColor!;
    
    switch (type) {
      case ButtonType.primary:
        return isOutlined ? Colors.transparent : Theme.of(context).primaryColor;
      case ButtonType.secondary:
        return isOutlined ? Colors.transparent : AppColors.secondary;
      case ButtonType.success:
        return isOutlined ? Colors.transparent : AppColors.success;
      case ButtonType.error:
        return isOutlined ? Colors.transparent : AppColors.error;
      case ButtonType.warning:
        return isOutlined ? Colors.transparent : AppColors.warning;
      case ButtonType.text:
        return Colors.transparent;
    }
  }

  Color _getTextColor(BuildContext context) {
    if (textColor != null) return textColor!;
    
    if (isOutlined || type == ButtonType.text) {
      return _getBackgroundColor(context);
    }
    
    return Colors.white;
  }
}

enum ButtonType {
  primary,
  secondary,
  success,
  error,
  warning,
  text,
}

enum ButtonSize {
  small,
  medium,
  large,
}