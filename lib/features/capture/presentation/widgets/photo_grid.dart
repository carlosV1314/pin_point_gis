import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class PhotoGrid extends StatelessWidget {
  final List<String> photos;
  final VoidCallback onAddPhoto;
  final ValueChanged<int> onRemovePhoto;

  const PhotoGrid({
    super.key,
    required this.photos,
    required this.onAddPhoto,
    required this.onRemovePhoto,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Fotos',
          style: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(color: cs.onSurface),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 110,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: photos.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              if (index == photos.length) {
                return _AddPhotoCard(onTap: onAddPhoto, colorScheme: cs);
              }
              return _PhotoCard(
                path: photos[index],
                onRemove: () => onRemovePhoto(index),
                colorScheme: cs,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _PhotoCard extends StatelessWidget {
  final String path;
  final VoidCallback onRemove;
  final ColorScheme colorScheme;

  const _PhotoCard({
    required this.path,
    required this.onRemove,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 96,
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: _resolveImageProvider(path),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              height: 20,
              width: 20,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 14, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  ImageProvider _resolveImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    }
    return FileImage(File(path));
  }
}

class _AddPhotoCard extends StatelessWidget {
  final VoidCallback onTap;
  final ColorScheme colorScheme;

  const _AddPhotoCard({required this.onTap, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      color: colorScheme.primary,
      strokeWidth: 1.5,
      borderType: BorderType.RRect,
      radius: const Radius.circular(16),
      dashPattern: const [6, 4],
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: SizedBox(
          width: 96,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.photo_camera_outlined, color: colorScheme.primary),
              const SizedBox(height: 6),
              Text(
                'Añadir',
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: colorScheme.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
