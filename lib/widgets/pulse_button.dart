import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class PulseButton extends StatelessWidget {
  final String text;
  final bool isLoading;
  final bool isOutlined;
  final VoidCallback? onTap;

  const PulseButton({
    super.key,
    required this.text,
    this.isLoading = false,
    this.isOutlined = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * 0.85;
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: width,
        decoration: BoxDecoration(
          gradient: isOutlined
              ? null
              : LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                ),
          border: isOutlined
              ? Border.all(color: Theme.of(context).colorScheme.error, width: 2)
              : null,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
              blurRadius: 16,
              spreadRadius: 3,
            ),
          ],
        ),
        child: isOutlined
            ? OutlinedButton(
                onPressed: isLoading ? null : onTap,
                style: Theme.of(context).outlinedButtonTheme.style!.copyWith(
                  backgroundColor: WidgetStateProperty.all(Colors.transparent),
                ),
                child: Text(text),
              )
            : ElevatedButton(
                onPressed: isLoading ? null : onTap,
                style: Theme.of(context).elevatedButtonTheme.style!.copyWith(
                  backgroundColor: WidgetStateProperty.all(Colors.transparent),
                  shadowColor: WidgetStateProperty.all(Colors.transparent),
                ),
                child: isLoading
                    ? SpinKitFadingCircle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        size: 24,
                      )
                    : Text(text),
              ),
      ),
    );
  }
}
