
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';
import 'package:sparkle/features/records/presentation/screens/widgets/category_picker.dart';
import 'package:sparkle/features/records/presentation/screens/widgets/date_picker.dart';
import 'package:sparkle/features/records/presentation/screens/widgets/file_upload_card.dart';
import 'package:sparkle/features/records/presentation/screens/widgets/form_field.dart';
import 'package:sparkle/features/records/presentation/screens/widgets/save_button.dart';
import 'package:sparkle/features/records/presentation/screens/widgets/share_togle.dart';
import 'package:sparkle/widgets/app_scaffold.dart';
import 'package:sparkle/widgets/cpi.dart';

class AddRecord extends GetView<RecordsController> {
    AddRecord({super.key});
final controller = Get.put(RecordsController());
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      // backgroundColor: const Color(0xFF0F1918),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F7F73),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Colors.white, size: 18),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Add record',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Obx(() => controller.isLoading.value
              ? const Padding(
                  padding: EdgeInsets.all(16),
                  child: SizedBox(
                    width: 20, height: 20,
                    child: CPI()
                  ),
                )
              :
              
               TextButton(
                  onPressed: controller.saveRecord,
                  child: const Text(
                    'Save',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )),
        ],
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              CategoryPickerCard(),
              const SizedBox(height: 14),
              FormFieldsCard(),
              const SizedBox(height: 14),
              DatePickerCard(),
              const SizedBox(height: 14),
              FileUploadCard(),
              const SizedBox(height: 14),
              ShareToggleCard(),
              const SizedBox(height: 14),
              SaveButton(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
