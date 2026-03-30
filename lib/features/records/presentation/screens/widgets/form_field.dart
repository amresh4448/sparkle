import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';
import 'package:sparkle/widgets/app_input_box.dart';

class FormFieldsCard extends GetView<RecordsController> {
  const FormFieldsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SparkleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppInputBox(
            placeHolder: 'Record title',
            hintText: 'e.g. Blood test CBC',
            controller: controller.titleController,
            //  errorText: controller.titleError.value,
            // maxline: 1,
            onChanged: (value) => controller.titleError(null),
          ),
          // Obx(() => _SparkleTextField(
          //   controller: controller.titleController,
          //   hint: 'e.g. Blood test CBC',
          //   errorText: controller.titleError.value,
          //   onChanged: (_) => controller.titleError(null),
          // )),
          const SizedBox(height: 14),

          // provider field
          // _FieldLabel('Provider / Doctor'),
          // const SizedBox(height: 6),
          // Obx(() => _SparkleTextField(
          //   controller: controller.providerController,
          //   hint: 'e.g. Metropolis Lab',
          //   errorText: controller.providerError.value,
          //   onChanged: (_) => controller.providerError(null),
          // )),
          AppInputBox(
            placeHolder: 'Provider / Doctor',
            hintText: 'e.g. Metropolis Lab',
            controller: controller.providerController,
            //  errorText: controller.providerError.value,
            // maxline: 1,
            onChanged: (value) => controller.providerError(null),
          ),
          const SizedBox(height: 14),
          AppInputBox(
            placeHolder: 'Notes (optional)',
            hintText: 'e.g. Blood test CBC',

            controller: controller.notesController,
            //  errorText: controller.notesError.value,
            maxline: 3,
          ),
          // notes field
          // _FieldLabel('Notes (optional)'),
          // const SizedBox(height: 6),
          // _SparkleTextField(
          //   controller: controller.notesController,
          //   hint: 'Any additional notes...',
          //   maxLines: 3,
          // ),
        ],
      ),
    );
  }
}

// class _FieldLabel extends StatelessWidget {
//   final String text;
//   const _FieldLabel(this.text);

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       text,
//       style: TextStyle(
//         fontSize: 12,
//         fontWeight: FontWeight.w600,
//         color: Colors.white.withOpacity(0.45),
//         letterSpacing: 0.4,
//       ),
//     );
//   }
// }

// class _SparkleTextField extends StatelessWidget {
//   final TextEditingController controller;
//   final String hint;
//   final String? errorText;
//   final int maxLines;
//   final ValueChanged<String>? onChanged;

//   const _SparkleTextField({
//     required this.controller,
//     required this.hint,
//     this.errorText,
//     this.maxLines = 1,
//     this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppInputBox(
//           placeHolder: ,
//            hintText: hint,
//             controller: controller,
//              errorText: errorText,
//               maxLines: maxLines,
//                onChanged: onChanged,
           
//            ),
//         TextField(
//           controller: controller,
//           maxLines: maxLines,
//           onChanged: onChanged,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 14,
//           ),
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(
//               color: Colors.white.withOpacity(0.25),
//               fontSize: 14,
//             ),
//             filled: true,
//             fillColor: Colors.white.withOpacity(0.06),
//             contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 14, vertical: 12),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: BorderSide.none,
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: BorderSide(
//                 color: errorText != null
//                     ? const Color(0xFFE05252).withOpacity(0.5)
//                     : Colors.transparent,
//                 width: 0.5,
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(
//                 color: Color(0xFF1F7F73),
//                 width: 1,
//               ),
//             ),
//           ),
//         ),
//         if (errorText != null) ...[
//           const SizedBox(height: 5),
//           Text(
//             errorText!,
//             style: const TextStyle(
//               fontSize: 11,
//               color: Color(0xFFE05252),
//             ),
//           ),
//         ],
//       ],
//     );
//   }
// }