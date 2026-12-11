import 'package:get/get.dart';
import '../model/transaction_model.dart';
import '../services/database_services.dart';

class transactionController extends GetxController{
  //transactionController transaction=Get.find();
  final DatabaseService database=DatabaseService();
  var transactions =<transaction_model>[].obs;
  var my_transactions =<transaction_model>[].obs;


  @override
  void onReady() {
    // TODO: implement onReady
    transactions.bindStream(database.getTransactions());
    my_transactions.bindStream(database.getMyTransactions());
    super.onReady();
  }

  @override
  void onInit(){
    transactions.bindStream(database.getTransactions());
    my_transactions.bindStream(database.getMyTransactions());
    super.onInit();
  }

}