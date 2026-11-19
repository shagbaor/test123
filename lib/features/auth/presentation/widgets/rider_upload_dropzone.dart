import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class RiderUploadDropzone extends StatelessWidget {
  const RiderUploadDropzone({
    required this.documentTitle,
    required this.onTap,
    super.key,
    this.uploadedFileName,
    this.onRemove,
  });

  final String documentTitle;
  final VoidCallback onTap;
  final String? uploadedFileName;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    if (uploadedFileName != null) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.colors.vpGreenLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.colors.vpGreen),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: context.colors.vpGreen.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                PhosphorIcons.fileText(),
                color: context.colors.vpGreen,
                size: 24,
              ),
            ),
            const Gap(14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    uploadedFileName!,
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpTextColor,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Gap(2),
                  Text(
                    'Uploaded successfully • 2.4 MB',
                    style: context.regular12.copyWith(
                      color: context.colors.vpGreen,
                    ),
                  ),
                ],
              ),
            ),
            if (onRemove != null)
              IconButton(
                onPressed: onRemove,
                icon: Icon(
                  PhosphorIcons.trash(),
                  color: context.colors.vpRed,
                  size: 20,
                ),
              ),
          ],
        ),
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: context.colors.vpStroke,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: context.colors.vpInputBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  PhosphorIcons.trayArrowUp(),
                  color: context.colors.vpIconColor,
                  size: 24,
                ),
              ),
              const Gap(16),
              Text(
                'Tap to upload $documentTitle',
                style: context.semiBold16.copyWith(
                  color: context.colors.vpTextColor,
                  fontSize: 15,
                ),
                textAlign: TextAlign.center,
              ),
              const Gap(4),
              Text(
                'JPG, PNG or PDF • Max size 10MB',
                style: context.regular12.copyWith(
                  color: context.colors.vpMuteText,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({
    required this.color,
  });

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(16),
    );

    final path = Path()..addRRect(rrect);
    final metrics = path.computeMetrics();

    for (final metric in metrics) {
      double distance = 0;
      const dashWidth = 6.0;
      const dashSpace = 4.0;
      while (distance < metric.length) {
        final extractPath = metric.extractPath(distance, distance + dashWidth);
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
