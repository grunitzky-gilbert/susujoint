/*
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart ' as under;
import 'package:flutter_paystack_plus/flutter_paystack_plus.dart';
import 'package:get/get.dart';
import 'package:susujoints/paymentMethod/card_verificatin.dart';
import '../constants/kamame.dart';
import '../model/model.dart';
import '../theme/app_colors.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';

class card_method extends StatefulWidget {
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
  final String transaction_id;
  final String user_photo;
  final String url;
  const card_method({super.key, required this.user_name, required this.user_email, required this.user_phone, required this.user_country, required this.user_city, required this.user_address, required this.user_sex, required this.bob,  required this.pp,required this.accessCode, required this.transaction_id,required this.user_photo,required this.url});
  @override
  State<card_method> createState() => _card_methodState();
}

class _card_methodState extends State<card_method> {
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;
  bool useGlassMorphism = false;
  bool useBackgroundImage = false;
  OutlineInputBorder? border;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  var publicKey = "${ka_ma_me.pilolo}";
  final plugin = PaystackPlugin();
  bool show_dailog=false;

  @override
  void initState() {
    border = OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey.withOpacity(0.7),
        width: 2.0,
      ),
    );
    plugin.initialize(publicKey: publicKey);
    super.initState();
  }
  PaymentCard _getCardFromUI() {
    // Using just the must-required parameters.
    List<String> month=expiryDate.split('/');
    return PaymentCard(
      number: cardNumber,
      cvc: cvvCode,
      expiryMonth: int.tryParse(month[0]),
      expiryYear: int.tryParse(month[1])!+2000,
    );
  }
  _chargeCard(String accessCode,BuildContext context) async {
    var charge = Charge()
      ..accessCode = accessCode
      ..card = _getCardFromUI();
    final response = await plugin.chargeCard(context, charge: charge);
    // Use the response

      if(response.status==true || response.verify==true){
        //card_model card_dd=new card_model(cardNumber: cardNumber, expiryDate: expiryDate, cardHolderName: cardHolderName, cvvCode: cvvCode);
        Get.offAll(() =>  cardverifyScreen(user_name: widget.user_name, user_email: widget.user_email, user_phone: widget.user_phone, user_country: widget.user_country, user_city: widget.user_city, user_address: widget.user_address, user_sex: widget.user_sex, bob: widget.user_sex,  pp: widget.pp, transaction_id: widget.transaction_id,user_photo:widget.user_photo, user_card: card_model(cardNumber: cardNumber, expiryDate: expiryDate, cardHolderName: cardHolderName, cvvCode: cvvCode), ));
      }else{
        setState(() {
          show_dailog=false;
        });
        customSnackBar("Account activation fee Payment Failed","${response.message}",Palette.error);
       // Get.offAll(() =>  cardverifyScreen(user_name: widget.user_name, user_email: widget.user_email, user_phone: widget.user_phone, user_country: widget.user_country, user_city: widget.user_city, user_address: widget.user_address, user_sex: widget.user_sex, bob: widget.user_sex, image: widget.image, pp: widget.pp, transaction_id: widget.transaction_id, user_card: card_dd,));
      }

  }
  
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      //appBar: AppBar(title:const Center(child: Text("Add Card"),) , backgroundColor: Colors.black,automaticallyImplyLeading: false,),
      body:Builder(
        builder:(BuildContext context){
        return Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: ExactAssetImage('assets/bg.png'),
                fit: BoxFit.fill,
              ),
              color: Colors.deepPurple,
            ),
            child: SafeArea(
              child: Column(
                children: <Widget>[
                  const SizedBox(
                    height: 30,
                  ),
                 /* under.CreditCardWidget(
                    glassmorphismConfig:
                    useGlassMorphism ? under.Glassmorphism.defaultConfig() : null,
                    cardNumber: cardNumber,
                    expiryDate: expiryDate,
                    cardHolderName: cardHolderName,
                    cvvCode: cvvCode,
                    bankName: 'Axis Bank',
                    frontCardBorder:
                    !useGlassMorphism ? Border.all(color: Colors.grey) : null,
                    backCardBorder:
                    !useGlassMorphism ? Border.all(color: Colors.grey) : null,
                    showBackView: isCvvFocused,
                    obscureCardNumber: true,
                    obscureCardCvv: true,
                    isHolderNameVisible: true,
                    cardBgColor: AppColors.cardBgColor,
                    backgroundImage:
                    useBackgroundImage ? 'assets/card_bg.png' : null,
                    isSwipeGestureEnabled: true,
                    onCreditCardWidgetChange:
                        (CreditCardBrand creditCardBrand) {},
                    customCardTypeIcons: <under.CustomCardTypeIcon>[
                      under.CustomCardTypeIcon(
                        cardType: under.CardType.mastercard,
                        cardImage: Image.asset(
                          'assets/mastercard.png',
                          height: 48,
                          width: 48,
                        ),
                      ),
                    ],
                  ),*/
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: <Widget>[
                          under.CreditCardForm(
                            formKey: formKey,
                            obscureCvv: false,
                            obscureNumber: false,
                            cardNumber: cardNumber,
                            cvvCode: cvvCode,
                            isHolderNameVisible: true,
                            isCardNumberVisible: true,
                            isExpiryDateVisible: true,
                            cardHolderName: cardHolderName,
                            expiryDate: expiryDate,
                            themeColor: Colors.blue,
                            textColor: Colors.white,
                            cardNumberDecoration: InputDecoration(
                              labelText: 'Number',
                              hintText: 'XXXX XXXX XXXX XXXX',
                              hintStyle: const TextStyle(color: Colors.white),
                              labelStyle: const TextStyle(color: Colors.white),
                              focusedBorder: border,
                              enabledBorder: border,
                            ),
                            expiryDateDecoration: InputDecoration(
                              hintStyle: const TextStyle(color: Colors.white),
                              labelStyle: const TextStyle(color: Colors.white),
                              focusedBorder: border,
                              enabledBorder: border,
                              labelText: 'Expired Date',
                              hintText: 'XX/XX',
                            ),
                            cvvCodeDecoration: InputDecoration(
                              hintStyle: const TextStyle(color: Colors.white),
                              labelStyle: const TextStyle(color: Colors.white),
                              focusedBorder: border,
                              enabledBorder: border,
                              labelText: 'CVV',
                              hintText: 'XXX',
                            ),
                            cardHolderDecoration: InputDecoration(
                              hintStyle: const TextStyle(color: Colors.white),
                              labelStyle: const TextStyle(color: Colors.white),
                              focusedBorder: border,
                              enabledBorder: border,
                              labelText: 'Card Holder',
                            ),
                            onCreditCardModelChange: onCreditCardModelChange,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          GestureDetector(
                            onTap: (){_onValidate(context);},
                            child: Container(
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: <Color>[
                                    AppColors.colorB58D67,
                                    AppColors.colorB58D67,
                                    AppColors.colorE5D1B2,
                                    AppColors.colorF9EED2,
                                    AppColors.colorFFFFFD,
                                    AppColors.colorF9EED2,
                                    AppColors.colorB58D67,
                                  ],
                                  begin: Alignment(-1, -4),
                                  end: Alignment(1, 4),
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              width: double.infinity,
                              alignment: Alignment.center,
                              child: const Text(
                                'Validate',
                                style: TextStyle(
                                  color: Colors.deepPurple,
                                  fontFamily: 'halter',
                                  fontSize: 14,
                                  package: 'flutter_credit_card',
                                ),
                              ),
                            ),
                          ),

                      ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );},
      ),
    );
  }
   _onValidate(BuildContext context) {
    if (formKey.currentState!.validate()) {
      print('valid!');
     // DateTime _new_date=new DateFormat("yyy-MM-dd").parse(expiryDate);
      setState(() {
        show_dailog=true;
      });
      show_dailog?_showAlertDialog(context):"";
      _chargeCard(widget.accessCode,context);

    } else {
      print('invalid!');
      customSnackBar("Card Invalid","Please provide valid card details",Palette.error);
    }
  }
  Future<void> _showAlertDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: Text('loading..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    ).then((_) {
      if (!show_dailog) {
        Navigator.of(context).pop();
      }
    });
  }
  void onCreditCardModelChange(under.CreditCardModel creditCardModel) {
    setState(() {
      cardNumber = creditCardModel.cardNumber;
      expiryDate = creditCardModel.expiryDate;
      cardHolderName = creditCardModel.cardHolderName;
      cvvCode = creditCardModel.cvvCode;
      isCvvFocused = creditCardModel.isCvvFocused;
    });
  }
}
*/