import 'package:flutter/material.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class MultiImagesViewer extends StatefulWidget {
  const MultiImagesViewer({
    super.key,
    this.model,
    this.images,
  }) : assert(model != null || images != null);

  final GeneralLaravelModel? model;
  final List<LaravelImage>? images;

  @override
  State<MultiImagesViewer> createState() => _MultiImagesViewerState();
}

class _MultiImagesViewerState extends State<MultiImagesViewer> with SingleTickerProviderStateMixin {
  final TransformationController _transformationController = TransformationController();
  late AnimationController _animationController;
  Animation<Matrix4>? _animation;
  TapDownDetails? _doubleTapDetails;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _animationController.addListener(() {
      _transformationController.value = _animation!.value;
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: RoyalColors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back),
          color: RoyalColors.white,
        ),
        backgroundColor: RoyalColors.black,
        title: Text(
          Language.imagesStudio,
          style: const TextStyle(color: RoyalColors.white),
        ),
      ),
      body: GestureDetector(
        onDoubleTapDown: (details) {
          _doubleTapDetails = details;
        },
        onDoubleTap: () {
          _handleDoubleTap();
        },
        child: InteractiveViewer(
          transformationController: _transformationController,
          minScale: 0.1,
          maxScale: 8.0,
          child: PageView.builder(
            itemCount: images.length,
            itemBuilder: (context, index) {
              final image = images[index];
              return LaravelCachedImage(
                radius: 0,
                width: size.width,
                height: size.height,
                url: image.imageUrl,
              );
            },
          ),
        ),
      ),
    );
  }

  List<LaravelImage> get images => widget.images ?? widget.model!.images;

  void _handleDoubleTap() {

    final position = _doubleTapDetails!.localPosition;
    final currentMatrix = _transformationController.value;
    final currentScale = currentMatrix.getMaxScaleOnAxis();
    final zoomIn = currentScale == 1.0;
    final targetScale = zoomIn ? 2.5 : 1.0;

    // Calculate translation to center the tap point
    final x = -position.dx * (targetScale - 1);
    final y = -position.dy * (targetScale - 1);

    final targetMatrix = Matrix4.identity()
      ..translate(x, y)
      ..scale(targetScale);

    _animation = Matrix4Tween(
      begin: _transformationController.value,
      end: targetMatrix,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward(from: 0);
  }
}
