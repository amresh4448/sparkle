
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class FirebaseService extends GetxService {
  static FirebaseService get to => Get.find();

  late FirebaseAuth auth;
  late FirebaseFirestore firestore;
  late FirebaseStorage storage;

  final RxBool isReady = false.obs;
  final Rxn<User> user = Rxn<User>();

  Future<FirebaseService> init() async {
    auth = FirebaseAuth.instance;
    firestore = FirebaseFirestore.instance;
    storage = FirebaseStorage.instance;

    auth.authStateChanges().listen((u) {
      user.value = u;
      isReady.value = true;
    });

    return this;
  }

  User? get currentUser => user.value;
  String? get userId => user.value?.uid;

  bool get isLoggedIn => user.value != null;
}