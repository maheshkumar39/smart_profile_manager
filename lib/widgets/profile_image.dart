import 'dart:io';
import 'package:flutter/material.dart';

class ProfileImage extends StatefulWidget {
  final String? imagePath;
  final double radius;
  final bool isEditable;
  final VoidCallback? onTap;

  const ProfileImage({
    super.key,
    this.imagePath,
    required this.radius,
    this.isEditable = false,
    this.onTap,
  });

  @override
  State<ProfileImage> createState() => _ProfileImageState();
}

class _ProfileImageState extends State<ProfileImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool imageExists =
        widget.imagePath != null && File(widget.imagePath!).existsSync();

    return GestureDetector(
      onTap: widget.isEditable ? widget.onTap : null,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Container(
                width: widget.radius * 2 + 12,
                height: widget.radius * 2 + 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(
                        context,
                      ).colorScheme.primary.withOpacity(0.4 * _animation.value),
                      Theme.of(context).colorScheme.secondary.withOpacity(
                        0.4 * _animation.value,
                      ),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withOpacity(0.3 * _animation.value),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              );
            },
          ),
          CircleAvatar(
            radius: widget.radius + 4,
            backgroundColor: Theme.of(
              context,
            ).colorScheme.primary.withOpacity(0.2),
            child: CircleAvatar(
              radius: widget.radius,
              backgroundColor: Theme.of(context).cardTheme.color,
              backgroundImage: imageExists
                  ? FileImage(File(widget.imagePath!))
                  : const AssetImage('assets/logo.png') as ImageProvider,
            ),
          ),
          if (widget.isEditable)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.secondary.withOpacity(0.5),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.camera_alt,
                  size: 20,
                  color: Theme.of(context).colorScheme.onSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
