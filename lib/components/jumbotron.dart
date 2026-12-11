import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../firebase_options.dart';
import '../model/transaction_model.dart';
import '../responsive.dart';
import '../user_authentication/loginScreen.dart';
import '../user_authentication/registerScreen.dart';
import '../widget/loading_view.dart';
import '../widget/platform.dart';
import '../widget/transaction_item.dart';
import 'main_button.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart' show  TargetPlatform;


class Jumbotron extends StatefulWidget  {
   Jumbotron({Key? key,}) ;

   @override
  _JumbotronState createState() => _JumbotronState();
}

  class _JumbotronState extends State<Jumbotron> {
  _JumbotronState({Key? key});


  @override
  void initState() {
    super.initState();
    DefaultFirebaseOptions.currentPlatform==TargetPlatform.android?createFile():null;
    checkPlatformAndHandleRedirect(context);

  }
  @override
  void dispose() {
    super.dispose();
  }
  Future<void> createFile() async {
    Directory? directory = await getExternalStorageDirectory();
    if (directory != null) {
      final path = directory.path;
      final file = File('$path/susujoints.txt');
      await file.writeAsString('Welcome to susujoint');
    }
  }

  void openPlayStore() async {
    final playStoreUrl = 'https://play.google.com/store/apps/details?id=susujoints.com.susujoints';
    if (await canLaunchUrl(Uri.parse(playStoreUrl))) {
      await launchUrl(Uri.parse(playStoreUrl));
    }

  }
  void checkPlatformAndHandleRedirect(BuildContext context) async {

    if (kIsWeb && DefaultFirebaseOptions.currentPlatform ==TargetPlatform.android) {
      // Show the dialog to Android users
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Open App'),
            content: Text('Do you want to open the app or continue using the web version?'),
            actions: <Widget>[
              TextButton(
                child: Text('Open App'),
                onPressed: () async {
                  openPlayStore();
                },
              ),
              TextButton(
                child: Text('Continue on Web'),
                onPressed: () async {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Container(
       // margin: EdgeInsets.symmetric(vertical: 20, horizontal: 40),
        child: Row(
          children: <Widget>[
            Expanded(
                child: Padding(
              padding: EdgeInsets.only(right: !isMobile(context) ? 40 : 0),
              child: Column(
                mainAxisAlignment: !isMobile(context)
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                crossAxisAlignment: !isMobile(context)
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: <Widget>[

                  SizedBox(height: 10),
                  our_platforms(),
                  SizedBox(height: 10),
                  Wrap(
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: <Widget>[
                      MainButton(
                        title: 'GET STARTED',
                        color: Colors.deepPurple,
                        tapEvent: () {
                          Get.to(()=>RegisterScreen());
                        },
                      ),
                      SizedBox(width: 10),
                      MainButton(
                        title: 'LOGIN NOW',
                        color:  Colors.deepPurple,
                        tapEvent: () {
                          Get.to(()=>loginScreen());

                        },
                      ),
                      SizedBox(width: 10),
                      kIsWeb?SizedBox.shrink():MainButton(
                        title: 'CUSTOMER SUPPORT',
                        color:  Colors.deepPurple,
                        tapEvent: () async {
                          await launchUrl(Uri.parse('https://wa.me/+233546343566?text=I%20need%20help%20with%20susujoint'));
                        },
                      )
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    ' Empowering Community Savings',
                    textAlign: isMobile(context) ? TextAlign.center : TextAlign.start,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Susujoint is an automated savings scheme that brings people together to achieve their financial goals.',
                    textAlign: isMobile(context) ? TextAlign.center : TextAlign.start,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: 40),
                  Text(
                    'Example:',
                    textAlign: isMobile(context) ? TextAlign.center : TextAlign.start,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: 10),
                  Text(
                    '10 friends contribute \$10 daily. Each member receives \$100 every 10 days.',
                    textAlign: isMobile(context) ? TextAlign.center : TextAlign.start,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),

                  SizedBox(height: 20),
                  Text(
                    'Important Notes:',
                    textAlign: isMobile(context) ? TextAlign.center : TextAlign.start,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: 10),
                  ListTile(
                    leading: Icon(Icons.monetization_on,color:Colors.deepPurple),
                    title:Text('One time fee of \$0.14 or GHS2 has been change to GHS5 Or \$0.5  to get onboard.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.tv,color:Colors.deepPurple),
                    title:Text('Now, you can make money by watching ads and use the money from the ads to fund members. Each ads you partake in pays GHS0.6 to your susucoins wallet. Meaning you can take part in the funding without using your own money to fund other members.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.account_circle,color:Colors.deepPurple),
                    title:Text('Current beneficiaries cannot fund themselves.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.swap_horiz_outlined,color:Colors.deepPurple),
                    title:Text('5% swapping fee on assets.'),
                  ) ,
                  ListTile(
                    leading: Icon(Icons.wallet,color:Colors.deepPurple),
                    title:Text('No fee for withdrawals.'),
                  ),


                  SizedBox(height: 20),
                  Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ready to start saving with SusuJoint?',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 10),
                          ListTile(
                            leading: Icon(Icons.download,color:Colors.deepPurple),
                            title:Text('Download the app now from the Google Play Store or visit our website at www.susujoints.com '),
                          ),
                          ListTile(
                            leading: Icon(Icons.join_full,color:Colors.deepPurple),
                            title: Text('Register now by clicking the \'Register\' or \'Get started\' button and provide the required information. By doing so, you\'re not only taking control of your finances, but also investing in a brighter tomorrow for yourself and your loved ones.'),
                          ),
                          const ListTile(
                            leading: Icon(Icons.payment_outlined,color:Colors.deepPurple),
                            title: Text('Set up your payment method:'),
                          ),
                          Text(
                            'To ensure seamless transactions, please set up your payment method by following these steps:',
                            textAlign: isMobile(context) ? TextAlign.center : TextAlign.start,
                            style: Theme.of(context).textTheme.headlineSmall,

                          ),
                          ListTile(
                            leading: Icon(Icons.payment_outlined ,color:Colors.deepPurple),
                            title: Text("Click on the \'Set Payment Method\' button"),
                          ),
                          ListTile(
                            leading: Icon(Icons.payment_outlined ,color:Colors.deepPurple),
                            title: Text("Choose your preferred payment option (e.g. mobile money, credit/debit card, bank transfer, etc.)"),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right ,color:Colors.deepPurple),
                            title: Text("Enter the required payment details"),
                          ),  ListTile(
                            leading: Icon(Icons.arrow_right ,color:Colors.deepPurple),
                            title: Text("Confirm your payment method by paying a one time account activation fee of GHS5.00. or \$0.5"),
                          ),

                          Text(
                            'By setting up your payment method, you\'ll be able to make contributions and withdrawals easily and securely. If you need help, feel free to reach out to our support team!',
                            textAlign: isMobile(context) ? TextAlign.center : TextAlign.start,
                            style: Theme.of(context).textTheme.headlineSmall,

                          ),

                          SizedBox(height: 20),

                          Text(
                            "Click the 'Create Group' button to:",
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 10),
                          ListTile(
                            leading: Icon(Icons.group ,color:Colors.deepPurple),
                            title: Text("Easily set up and manage your Susu group"),
                          ),
                          ListTile(
                            leading: Icon(Icons.share ,color:Colors.deepPurple),
                            title: Text("Invite  friends and family to join"),
                          ),
                          ListTile(
                            leading: Icon(Icons.track_changes ,color:Colors.deepPurple),
                            title: Text("Track contributions and balances in one place"),
                          ),
                          ListTile(
                            leading: Icon(Icons.tv ,color:Colors.deepPurple),
                            title: Text("Click susucoins from the main dashboard to get paid for watching ads and use these coins to fund group members or you can also fund from your wallet. This feature is not available on the web"),
                          ),
                          ListTile(
                            leading: Icon(Icons.money ,color:Colors.deepPurple),
                            title: Text("Fund group members in rotational manner and reach your financial goals together"),
                          ),
                          SizedBox(height: 20),

                          Text(
                            "Swap your assets for cash and withdraw to your bank account in just a few taps!",
                            style: Theme.of(context).textTheme.headlineSmall,

                          ),
                          SizedBox(height: 10),
                          ListTile(
                            leading: Icon(Icons.swap_horiz, color: Colors.deepPurple),
                            title: Text("Easily convert your assets to balance"),
                          ),
                          ListTile(
                            leading: Icon(Icons.account_balance, color: Colors.deepPurple),
                            title: Text("Withdraw your funds to your bank account"),
                          ),
                          ListTile(
                            leading: Icon(Icons.lock, color: Colors.deepPurple),
                            title: Text("Enjoy fast and secure transactions"),
                          ),

                          SizedBox(height: 20),
                          Text(
                            "Important Note:",
                            style: Theme.of(context).textTheme.headlineSmall,

                          ),
                          SizedBox(height: 10),
                          Text(
                            "A small processing fee of 5% will be deducted from your total assets for each swap. This fee helps us maintain a secure and efficient platform for your convenience.",
                            style: Theme.of(context).textTheme.headlineSmall,

                          ),
                          SizedBox(height: 20),
                          Text(
                            "Withdraw Your Funds Easily!",
                            style: Theme.of(context).textTheme.headlineSmall,

                          ),
                          SizedBox(height: 10),
                          Text(
                            "Click the 'Withdrawal' button and get instant access to your money - no fees, no hassle!",
                            style: Theme.of(context).textTheme.headlineSmall,

                          ),
                          ListTile(
                            leading: Icon(Icons.account_balance,color:Colors.deepPurple),
                            title: Text("Withdraw directly into your account"),
                          ),
                          ListTile(
                            leading: Icon(Icons.monetization_on_outlined,color:Colors.deepPurple),
                            title: Text("No hidden fees or charges"),
                          ),
                          ListTile(
                            leading: Icon(Icons.security,color:Colors.deepPurple),
                            title: Text("Fast and secure transactions"),
                          ),
                          SizedBox(height: 20),

                          Text(
                            "Get your money when you need it. Click 'Withdrawal' now and enjoy the convenience!",
                            style: Theme.of(context).textTheme.headlineSmall,

                          ),


                        ],
                      )
                  ),
                  SizedBox(height: 16),

                  Wrap(
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: <Widget>[
                      MainButton(
                        title: 'GET STARTED',
                        color: Colors.deepPurple,
                        tapEvent: () {
                          Get.to(()=>RegisterScreen());
                        },
                      ),
                      SizedBox(width: 10),
                      MainButton(
                        title: 'LOGIN NOW',
                        color:  Colors.deepPurple,
                        tapEvent: () {
                          Get.to(()=>loginScreen());
                        },
                      ),
                      SizedBox(width: 10),
                      kIsWeb?SizedBox.shrink():MainButton(
                        title: 'CUSTOMER SUPPORT',
                        color:  Colors.deepPurple,
                        tapEvent: () async {
                          await launchUrl(Uri.parse('https://wa.me/+233546343566?text=I%20need%20help%20with%20susujoint'));

                        },
                      )
                    ],
                  ),

                  SizedBox(height: 16),
                  Padding(
                    padding: EdgeInsets.only(left: 0, right: 0),
                    child: _buildTransactionTitle(),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0),
                    child: _buildTransanctions(),
                  ),
                ],
              ),

            )
            ),
          ],
        ));
  }
  Widget _buildTransactionTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Transactions",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "Type",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ),
        Icon(Icons.expand_more_rounded),
      ],
    );
  }
  Widget _buildTransanctions() {
    return StreamBuilder<QuerySnapshot>(
        stream:FirebaseFirestore.instance.collection("funding").orderBy("paidDate",descending: true).limit(20).snapshots(),
        builder: (context,snapshot){
          if(snapshot.hasError){
            return Text(snapshot.error.toString());
          }
          if(!(snapshot.hasData)){
            return LoadingView();
          }

          List<transaction_model>transactions =snapshot.data!.docs.map((doc) => transaction_model.fromSnapshot(doc)).toList();
          return Column(
            children: List.generate(
              transactions.length,
                  (index) => TransactionItem(transactions[index]),
            ),
          );

        }
    );

  }
}
