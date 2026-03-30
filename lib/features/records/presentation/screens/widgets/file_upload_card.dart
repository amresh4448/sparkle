import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class FileUploadCard extends GetView<RecordsController> {
  const FileUploadCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SparkleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Attachment (optional)',
            style: AppTextStyles.bodyBold1.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.secondryBlack,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 10),
          Obx(() {
            final file = controller.selectedFile.value;

            if (file != null) {
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1F7F73),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFF1F7F73).withOpacity(0.3),
                    width: 0.5,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1F7F73).withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.insert_drive_file_outlined,
                        size: 18,
                        color: Color(0xFF1F7F73),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            file.name,
                            style: AppTextStyles.bodyBold1.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondryBlack,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            '${(file.size / 1024).toStringAsFixed(1)} KB',
                            style: AppTextStyles.bodyBold1.copyWith(
                              fontSize: 11,
                              color: AppColors.secondryBlack,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: controller.removeFile,
                      child: Icon(
                        Icons.close,
                        size: 18,
                        color: AppColors.secondryBlack,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (controller.isLoading.value &&
                controller.uploadProgress.value > 0) {
              return Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: controller.uploadProgress.value,
                      minHeight: 4,
                      backgroundColor: Colors.white.withOpacity(0.1),
                      valueColor: const AlwaysStoppedAnimation(
                        Color(0xFF1F7F73),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Uploading...',
                    style: AppTextStyles.bodyBold1.copyWith(
                      fontSize: 12,
                      color: AppColors.secondryBlack,
                    ),
                  ),
                ],
              );
            }

            return GestureDetector(
              onTap: controller.pickFile,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: AppColors.grey20,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.secondryBlack.withOpacity(0.1),
                    width: 0.5,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.upload_outlined,
                      size: 28,
                      color: AppColors.secondryBlack,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap to upload file',
                      style: AppTextStyles.bodyBold1.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondryBlack.withOpacity(0.5),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'PDF, JPG, PNG up to 10 MB',
                      style: AppTextStyles.bodyBold1.copyWith(
                        fontSize: 11,
                        color: AppColors.secondryBlack.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
