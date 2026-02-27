import 'package:flutter/material.dart';
import '../models/kuaishou_id.dart';
import '../utils/constants.dart';

class IdTile extends StatelessWidget {
  final KuaishouId idData;
  final VoidCallback onDelete;
  final bool isLastItem;

  const IdTile({
    super.key,
    required this.idData,
    required this.onDelete,
    this.isLastItem = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isChecking = idData.status.toLowerCase() == 'checking';
    final bool isError = idData.errorMsg != null;

    return Container(
      margin: EdgeInsets.only(
        bottom: isLastItem ? 0 : 12,
        left: AppPadding.large,
        right: AppPadding.large,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isError ? Colors.red.shade300 : AppColors.border,
          width: 0.4,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.large),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: idData.statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          idData.id,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppPadding.small),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: idData.statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isChecking)
                              SizedBox(
                                width: 12,
                                height: 12,
                                child: CustomPaint(
                                  painter: _DottedCirclePainter(color: idData.statusColor),
                                ),
                              )
                            else
                              Icon(
                                idData.statusIcon,
                                size: 14,
                                color: idData.statusColor,
                              ),
                            const SizedBox(width: 8),
                            Text(
                              idData.status,
                              style: TextStyle(
                                fontSize: 12,
                                color: idData.statusColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        idData.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  if (idData.errorMsg != null) ...[
                    const SizedBox(height: AppPadding.small),
                    Text(
                      idData.errorMsg!,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.red.shade300,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Center(
              child: IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete, color: Color(0xFFA3A3A3),  size: 20),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DottedCirclePainter extends CustomPainter {
  final Color color;

  _DottedCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final double radius = size.width / 2;
    final center = Offset(radius, radius);
    const double dashLength = 3.0;
    const double spaceLength = 2.0;
    final double circumference = 2 * 3.14159 * radius;
    final double totalDashSpace = dashLength + spaceLength;
    final int dashCount = (circumference / totalDashSpace).floor();

    for (int i = 0; i < dashCount; i++) {
      final double startAngle = (i * totalDashSpace / radius);
      final double sweepAngle = dashLength / radius;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}