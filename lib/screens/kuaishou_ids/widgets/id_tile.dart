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
    return Container(
      margin: EdgeInsets.only(
        bottom: isLastItem ? 0 : 15,
        left: AppPadding.large,
        right: AppPadding.large,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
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
                        width: 8,
                        height: 8,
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
                            fontWeight: FontWeight.w500,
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
                          border: Border.all(color: idData.statusColor.withOpacity(0.3)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              idData.statusIcon,
                              size: 14,
                              color: idData.statusColor,
                            ),
                            const SizedBox(width: 4),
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
                icon: const Icon(Icons.delete, color: Colors.white, size: 20),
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