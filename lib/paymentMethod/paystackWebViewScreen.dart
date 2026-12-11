import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:susujoints/account_activation/activate_accout.dart';
import 'package:susujoints/model/user_card.dart';
import 'package:susujoints/paymentMethod/card_verificatin.dart';
import 'package:susujoints/theme/palette.dart';
import 'package:susujoints/widget/custom_snackbar.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaystackWebViewScreen extends StatefulWidget {
  final String user_name;
  final String user_email;
  final String user_phone;
  final String user_country;
  final String user_city;
  final String user_address;
  final String user_sex;
  final String bob;
  final String pp;
  final String accessCode;
  final String reference;
  final String user_photo;
  final String checkoutUrl;
  final double amount;

  const PaystackWebViewScreen(
      {Key? key,
      required this.user_name,
      required this.user_email,
      required this.user_phone,
      required this.user_country,
      required this.user_city,
      required this.user_address,
      required this.user_sex,
      required this.bob,
      required this.pp,
      required this.accessCode,
      required this.reference,
      required this.user_photo,
      required this.checkoutUrl,
      required this.amount})
      : super(key: key);

  @override
  State<PaystackWebViewScreen> createState() => _PaystackWebViewScreenState();
}

class _PaystackWebViewScreenState extends State<PaystackWebViewScreen> {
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
              Get.offAll(() => cardverifyScreen(
                    user_name: widget.user_name,
                    user_email: widget.user_email,
                    user_phone: widget.user_phone,
                    user_country: widget.user_country,
                    user_city: widget.user_city,
                    user_address: widget.user_address,
                    user_sex: widget.user_sex,
                    bob: widget.user_sex,
                    pp: widget.pp,
                    transaction_id: widget.reference,
                    user_photo: widget.user_photo,
                    
                  ));
              return NavigationDecision.prevent;
            }

            // Handle Paystack redirect on failure or cancellation
            if (url.contains('status=failed') ||
                url.contains('status=cancelled')) {
              Get.offAll(() => cardverifyScreen(
                    user_name: widget.user_name,
                    user_email: widget.user_email,
                    user_phone: widget.user_phone,
                    user_country: widget.user_country,
                    user_city: widget.user_city,
                    user_address: widget.user_address,
                    user_sex: widget.user_sex,
                    bob: widget.user_sex,
                    pp: widget.pp,
                    transaction_id: widget.reference,
                    user_photo: widget.user_photo,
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
            user_name: widget.user_name,
            user_email: widget.user_email,
            user_phone: widget.user_phone,
            user_country: widget.user_country,
            user_city: widget.user_city,
            user_address: widget.user_address,
            user_sex: widget.user_sex,
            bob: widget.bob,
            pp: widget.pp,
            user_photo: widget.user_photo,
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
