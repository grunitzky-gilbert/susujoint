import 'dart:io';
import 'dart:typed_data';
import "package:firebase_storage/firebase_storage.dart" as firebase_storage;
import 'package:firebase_storage/firebase_storage.dart';

class StorageService{
  final firebase_storage.FirebaseStorage storage=firebase_storage.FirebaseStorage.instance;

  Future<UploadTask>  UploadImageWeb(File image) async {
    final bytes= await image.readAsBytes();
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    final uint8list=Uint8List.fromList(bytes);
    Reference reference = storage.ref().child(fileName);
    UploadTask uploadTask = reference.putBlob(uint8list);
    return uploadTask;
  }


  UploadTask UploadImage(File image) {
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    Reference reference = storage.ref().child(fileName);
    UploadTask uploadTask = reference.putFile(image);
    return uploadTask;
  }


  Future<String>getDownloadURL(String imageName)async{
    String downloadURL=await storage.ref('users/$imageName').getDownloadURL();
    return downloadURL;
  }

  }



