import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:susujoints/account_activation/activate_accout.dart';
import 'package:susujoints/fund/cc_screen.dart';
import 'package:susujoints/model/group_model.dart';
import 'package:susujoints/model/user_card.dart';
import 'package:susujoints/model/user_model.dart';
import 'package:susujoints/paymentMethod/card_verificatin.dart';
import 'package:susujoints/theme/palette.dart';
import 'package:susujoints/widget/custom_snackbar.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends StatefulWidget {
  final user_model user;
  final String accessCode;
  final String reference;
  final String checkoutUrl;
  final double amount;
  final group_model group;

  const WebViewScreen(
      {Key? key,
      required this.user,
      required this.accessCode,
      required this.reference,
      required this.checkoutUrl,
      required this.amount,
      required this.group})
      : super(key: key);

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _hasNavigatedToVerify = false;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _isLoading = true),
          onPageFinished: (_) => setState(() => _isLoading = false),
          onNavigationRequest: (NavigationRequest request) {
            final url = request.url;

            //  Handle successful payment verification redirect
            if (!(url.contains('status=failed')) ||
                !(url.contains('status=cancelled')) ||
                !(url.contains('status=undefined'))) {
              final uri = Uri.parse(url);
              final reference2 = uri.queryParameters['reference'];
              _hasNavigatedToVerify = true;
              Get.offAll(() => ccScreen(
                    transaction_id: widget.reference, 
                    user: widget.user,
                    group: widget.group, 
                    display_text: '', 
                    card:card_model(
                       cardNumber: '', expiryDate: '', cardHolderName: '', cvvCode: '',
                    ),
                    access_code: widget.accessCode,
                    
                  ));
              return NavigationDecision.prevent;
            }

            // Handle Paystack redirect on failure or cancellation
            if (url.contains('status=failed') ||
                url.contains('status=cancelled')) {
              Get.offAll(() => cardverifyScreen(
                    user_name: widget.user.user_name,
                    user_email: widget.user.user_email,
                    user_phone: widget.user.user_phone,
                    user_country: widget.user.user_country,
                    user_city: widget.user.user_city,
                    user_address: widget.user.user_address,
                    user_sex: widget.user.user_sex,
                    bob: widget.user.user_sex,
                    pp: widget.user.pp,
                    transaction_id: widget.reference,
                    user_photo: widget.user.user_photo,
                  ));

              Navigator.pop(context, {
                "status": "failed",
              });
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.checkoutUrl));
  }

  @override
  void dispose() {
    //  Detect if user closed before finishing
    if (!_hasNavigatedToVerify) {
      customSnackBar("Account activation",
          "Payment for account activation failed. Try again", Palette.error);
      Get.to(() => PaymentScreenN(
            user_name: widget.user.user_name,
            user_email: widget.user.user_email,
            user_phone: widget.user.user_phone,
            user_country: widget.user.user_country,
            user_city: widget.user.user_city,
            user_address: widget.user.user_address,
            user_sex: widget.user.user_sex,
            bob: widget.user.user_sex,
            pp: widget.user.pp,
            user_photo: widget.user.user_photo,
          ));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          "COMPLETE PAYMENT",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () {
            Navigator.pop(context, {"status": "cancelled"});
            Get.back();
          },
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(2)),
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(color: Colors.deepPurple),
            ),
        ],
      ),
    );
  }
}
