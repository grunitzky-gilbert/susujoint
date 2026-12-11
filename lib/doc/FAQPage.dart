import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'FAQItem.dart';

class FAQPage extends StatelessWidget {
  const FAQPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQ',style: TextStyle(fontSize: 20,color:Colors.white,fontWeight: FontWeight.bold)),
        elevation: 2.0,
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: kIsWeb ? size.width*0.2 : 0,right: kIsWeb ? size.width*0.2 : 0),
        child: Container(
          width:kIsWeb? size.width*0.6:size.width,
          child: ListView(
            children: [
              FAQItem(
                question: 'What is Susujoint?',
                answer:
                'Susujoint is a mobile app that enables users to save and invest money in a collaborative and secure way.',
              ),
              FAQItem(
                question: 'How do I get started with Susujoint?',
                answer:
                'To get started, simply download the app or visit https://susujoints.com, register with your details, and join a group or create one with your friends or family.',
              ),
              FAQItem(
                question: 'Is there account activation fee?',
                answer:
                'Yes, one time account activation fee of 2GHS(\$0.5 or 5 cedus) is needed to setup your account',
              ),
              FAQItem(
                question: 'Can I take part in the group funding without funding from my account?',
                answer:
                'Yes, susujoint has made it not possible for you fund group members without using your own money. Its not available on the web ',
              ),
              FAQItem(
                question: 'How can i fund member without using my own money?',
                answer:
                'After successful registration, click on susucoins from the dashboard and take part in the reward program. Each ads you take part in award you with GHS0.60. When you susucoin is equal to your funding amount, you can use this coin to fund members when you click on fund button to fund your members. Its not available on the web. Its currently available on android and iso  ',
              ),
              FAQItem(
                question: 'Which countries is Susujoint available in?',
                answer:
                'Susujoint is available to every country world wide. Ghanaians can use mobile money or card while other countries can use card  ',
              ),
              FAQItem(
                question: 'Having problem registering?',
                answer:
                'After providing all the registration requirement, you must ensure that the 5 Ghana Cedis or 0.5\$ is available in your account set as payment method else you can not register ',
              ),
              FAQItem(
                question: 'How to withdraw my fundings?',
                answer:
                'First of all, click on asset and swap your fundings to your balance and finally click on withdraw to withdraw to your account provided during registration. We do not allow third party registration. Withdrawal takes from 24hours to 48hours to reflect in your account',
              ),
              FAQItem(
                question: 'How do i fund my group member?',
                answer:
                'Login to you susujoint account and click on fund and choose your fund from either susucoins or from your wallet on your dashboard. When you select fund from wallet, a payment request will be sent to you once you approve, your group member will receive your funding in his or her assest',
              ),
              FAQItem(
                question: 'What are the benefits of using Susujoint?',
                answer:
                'Susujoint offers a range of benefits, including secure savings, collaborative investing, easy tracking, and reminders and notifications.',
              ),
              FAQItem(
                question: 'What happens when a member of a particular group receives fundind leave the group or refuse to fund other members?',
                answer:
                'Is such case, the group admin will have to replace that member with a new member for the circle to be complete.',
              ),
              FAQItem(
                question: 'How do I make payments or contributions?',
                answer:
                ' You can make payments or contributions using various payment methods, including: Mobile money, Bank transfer,Card payments, Mpesa',
              ),

              FAQItem(
                question: 'Is my personal and financial information safe?',
                answer:
                'Absolutely! Our app uses end-to-end encryption and adheres to strict data protection policies to ensure your information is secure.',
              ),
              FAQItem(
                question: 'How do I contact support?',
                answer:
                'If you have any questions or concerns, you can reach us through: In-app support: Tap the "Help"  in the app to chat with our support team. Phone: Call us on +233 054 634 3566',
              ),
              FAQItem(
                question: 'What are the terms and conditions of using Susujoint?',
                answer:
                'Our terms and conditions can be found on our website or in the app. Please review them carefully before using the app.',
              ),
              FAQItem(
                question: 'Who is the owner of Susujoint?',
                answer:
                'Susujoint is develop and owned by CodeVista LTD. A software company in Ghana',
              ),
              // Add more FAQ items as needed
            ],
          ),
        ),
      ),
    );
  }
}