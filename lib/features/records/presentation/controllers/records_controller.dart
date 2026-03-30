import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/records/data/models/health_recod.dart';
import 'package:sparkle/features/records/data/models/record_model.dart';
import 'package:sparkle/features/records/data/repository/record_repo.dart';



class RecordsController extends GetxController {

final FirebaseService  _firebaseService  = Get.find<FirebaseService>();
final RecordRepository _recordRepository = Get.find<RecordRepository>();

  // records list
  final records = <RecordModel>[].obs;

  final isLoading      = false.obs;
  final uploadProgress = 0.0.obs;
  final error          = RxnString(); 

  // form controllers
  final titleController    = TextEditingController();
  final providerController = TextEditingController();
  final notesController    = TextEditingController();

  // form observables
  final selectedCategory = RecordCategory.labReport.obs;
  final selectedDate     = DateTime.now().obs;
  final selectedFile     = Rxn<PlatformFile>();
  final isShared         = false.obs;

  // validation errors
  final titleError    = RxnString();
  final providerError = RxnString();

  @override
  void onInit() {
    super.onInit(); 
       loadRecords(); // optional: auto-load on controller init

  }

  @override
  void onClose() {
    titleController.dispose();
    providerController.dispose();
    notesController.dispose();
    super.onClose();
  }

  // ── Record list ────────────────────────────────────

  Future<void> loadRecords() async {
    try {
      isLoading(true);
      error(null);
      final uid = _firebaseService.auth.currentUser?.uid;
      if (uid == null) {
        error('User not logged in');
        return;
      }
      records.value = await _recordRepository.fetchRecords(uid);
    } catch (e) {
      error(e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> addRecord(RecordModel record) async {
    try {
      final uid = _firebaseService.auth.currentUser?.uid;
      if (uid == null) return;
      await _recordRepository.createRecord(uid, record);
      await loadRecords();
    } catch (e) {
      Get.snackbar('Error', e.toString(),
        backgroundColor: const Color(0xFFE05252),
        colorText: Colors.white);
    }
  }

  // ── Add record form ────────────────────────────────

  void selectCategory(RecordCategory cat) => selectedCategory(cat);
  void selectDate(DateTime date)           => selectedDate(date);
  void toggleShared(bool val)              => isShared(val);

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );
    if (result != null && result.files.isNotEmpty) {
      selectedFile(result.files.first);
    }
  }

  void removeFile() => selectedFile(null);

  bool _validate() {
    bool valid = true;
    titleError(null);
    providerError(null);
    if (titleController.text.trim().isEmpty) {
      titleError('Title is required');
      valid = false;
    }
    if (providerController.text.trim().isEmpty) {
      providerError('Provider is required');
      valid = false;
    }
    return valid;
  }

  void _resetForm() {
    titleController.clear();
    providerController.clear();
    notesController.clear();
    selectedCategory(RecordCategory.labReport);
    selectedDate(DateTime.now());
    selectedFile(null);
    isShared(false);
    titleError(null);
    providerError(null);
    uploadProgress(0);
  }

    Future<void> saveRecord() async {
    if (!_validate()) return;

    try {
      isLoading(true);
      uploadProgress(0);

      final uid = _firebaseService.auth.currentUser?.uid;
      if (uid == null) {
        Get.snackbar(
          'Error', 'User not logged in',
          backgroundColor: const Color(0xFFE05252),
          colorText: Colors.white,
        );
        return;
      }

      final id = DateTime.now().millisecondsSinceEpoch.toString();

      // file upload (uncomment when storage is ready)
      String? fileUrl;
      if (selectedFile.value?.path != null) {
        uploadProgress(0.3);
        // fileUrl = await _recordRepository.uploadFile(
        //   selectedFile.value!.path!, id);
        uploadProgress(0.8);
      }

      // ✅ build RecordModel — this is what Firestore needs
      final recordModel = RecordModel(
        id:          id,
        title:       titleController.text.trim(),
        category:    selectedCategory.value.name, // ✅ store as string e.g. "labReport"
        date:        selectedDate.value,           // ✅ DateTime for RecordModel
        provider:    providerController.text.trim(),
        notes:       notesController.text.trim(),
        fileUrl:     fileUrl,
        isShareable: isShared.value,
        ownerId:     uid,
      );

      // ✅ THIS IS THE MISSING LINE — actually saves to Firestore
      await _recordRepository.createRecord(uid, recordModel);

      uploadProgress(1.0);

      // ✅ reload list so new record appears immediately
      await loadRecords();

      // ✅ reset form fields
      _resetForm();

      Get.back();
      Get.snackbar(
        'Record saved',
        '${selectedCategory.value.label} added successfully',
        backgroundColor: const Color(0xFF1F7F73),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    } catch (e) {
      Get.snackbar(
        'Error', 'Failed to save record. Please try again.',
        backgroundColor: const Color(0xFFE05252),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    } finally {
      isLoading(false);
    }
  }

  String formatDate(DateTime d) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month]} ${d.year}';
  }
}