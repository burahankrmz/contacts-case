import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:palette_generator_master/palette_generator_master.dart';

import 'place_holder_avatar.dart';

class ColorShadowedImageAvatar extends StatefulWidget {
  final String? imageUrl;
  final Uint8List? localeImageBytes;

  const ColorShadowedImageAvatar({
    super.key,
    this.imageUrl,
    this.localeImageBytes,
  });

  @override
  State<ColorShadowedImageAvatar> createState() => _ColorShadowedImageAvatarState();
}

class _ColorShadowedImageAvatarState extends State<ColorShadowedImageAvatar> {
  final ValueNotifier<ImageProvider?> _imageProvider = ValueNotifier<ImageProvider?>(null);
  final ValueNotifier<Color> _shadowColor = ValueNotifier<Color>(Colors.grey);

  static const int _sampleSize = 40;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setupAndGenerate();
    });
  }

  @override
  void didUpdateWidget(covariant ColorShadowedImageAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);

    final urlChanged = oldWidget.imageUrl != widget.imageUrl;
    final bytesChanged = oldWidget.localeImageBytes != widget.localeImageBytes;

    if (urlChanged || bytesChanged) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _setupAndGenerate();
      });
    }
  }

  ImageProvider? _buildProvider() {
    if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      return CachedNetworkImageProvider(widget.imageUrl!);
    }
    if (widget.localeImageBytes != null && widget.localeImageBytes!.isNotEmpty) {
      return MemoryImage(widget.localeImageBytes!);
    }
    return null;
  }

  Future<void> _setupAndGenerate() async {
    final provider = _buildProvider();
    if (provider == null) {
      if (!mounted) return;
      _imageProvider.value = null;
      _shadowColor.value = Colors.grey;
      return;
    }

    if (!mounted) return;
    _imageProvider.value = provider;
    _shadowColor.value = Colors.grey;

    try {
      await precacheImage(provider, context);

      final resized = ResizeImage(provider, width: _sampleSize, height: _sampleSize);

      final palette = await PaletteGeneratorMaster.fromImageProvider(
        resized,
        size: Size(_sampleSize.toDouble(), _sampleSize.toDouble()),
        maximumColorCount: 8,
        generateHarmony: false,
        filters: const [],
        enableCaching: true,
        timeout: const Duration(seconds: 2),
      );

      final dominant = palette.dominantColor?.color ?? Colors.grey;

      if (!mounted) return;
      _shadowColor.value = dominant;
    } catch (_) {
      if (!mounted) return;
      _shadowColor.value = Colors.grey;
    }
  }

  @override
  void dispose() {
    _imageProvider.dispose();
    _shadowColor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ImageProvider?>(
      valueListenable: _imageProvider,
      builder: (context, provider, _) {
        if (provider == null) return PlaceHolderAvatar();

        final avatar = CircleAvatar(
          radius: 48.r,
          backgroundColor: Colors.white,
          foregroundImage: provider,
        );

        return ValueListenableBuilder<Color>(
          valueListenable: _shadowColor,
          child: avatar,
          builder: (context, shadowColor, child) {
            return RepaintBoundary(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: shadowColor.withValues(alpha: 0.55),
                      offset: const Offset(0, 0),
                      blurRadius: 28.r,
                      spreadRadius: 6.r,
                    ),
                  ],
                ),
                child: child,
              ),
            );
          },
        );
      },
    );
  }
}
