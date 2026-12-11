import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:susujoints/user_authentication/chooseImage.dart';
import '../responsive.dart';
import '../theme/palette.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import 'package:flutter/foundation.dart';

class RegisterScreen extends StatefulWidget {
  static const String routeName='/RegisterScreen';
  static Route route(){
    return MaterialPageRoute(
      settings: RouteSettings(name: routeName),
      builder: (_)=>RegisterScreen(),
    );
  }
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
   TextEditingController user_name=new TextEditingController();
   TextEditingController user_email=new TextEditingController();
   TextEditingController user_phone=new TextEditingController();
   TextEditingController user_country=new TextEditingController();
   TextEditingController user_city=new TextEditingController();
   TextEditingController user_address=new TextEditingController();
  TextEditingController _dateController = TextEditingController();
   final formKey=GlobalKey<FormState>();
   String radioValue="Male";
  late DateTime selectedDate ;
   String user_g_name="";
   String user_token="";
   late DateTime user_r_date;

   @override
   void initState() {
     setState(() {
       selectedDate=DateTime.now();
     });

     super.initState();
   }


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    //input widgets
    final nameField=TextFormField(autofocus: false,controller: user_name,keyboardType: TextInputType.name,/*validator: (){},*/onSaved:(value){user_name.text=value!;} ,textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.account_circle),
        contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
        hintText: " Full Name",
        border:OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
      ),);

    final emailField=TextFormField(autofocus: false,controller: user_email,keyboardType: TextInputType.emailAddress,/*validator: (){},*/onSaved:(value){user_email.text=value!;} ,textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.mail),
        contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
        hintText: "Email",
        border:OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
      ),);

    final phoneField=TextFormField(autofocus: false,controller: user_phone,keyboardType: TextInputType.phone,/*validator: (){},*/onSaved:(value){user_phone.text=value!;} ,textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.phone),
        contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
        hintText: "Phone Number",
        border:OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
      ),);

    final CountryField=TextFormField(autofocus: false,controller: user_country,keyboardType: TextInputType.text,/*validator: (){},*/onSaved:(value){user_country.text=value!;} ,textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.edit_location_alt),
        contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
        hintText: "Country",
        border:OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
      ),);

    final CityField=TextFormField(autofocus: false,controller: user_city,keyboardType: TextInputType.text,/*validator: (){},*/onSaved:(value){user_city.text=value!;} ,textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.location_city),
        contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
        hintText: "City",
        border:OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
      ),);

    final AddressField=TextFormField(autofocus: false,controller: user_address,keyboardType: TextInputType.streetAddress,/*validator: (){},*/onSaved:(value){user_address.text=value!;} ,textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.location_city),
        contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
        hintText: "Street Address",
        border:OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
      ),);


    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
        backgroundColor:  Colors.deepPurple,
        leading: IconButton( icon: Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body:  SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            color: Colors.white,
            child:Padding(
              padding: const EdgeInsets.all(26.0),
              child: Form(
              key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      SizedBox(height: 25),
                      nameField,
                      SizedBox(height: 25),
                      emailField,
                      SizedBox(height: 25),
                      phoneField,
                      SizedBox(height: 25),
                      CountryField,
                      SizedBox(height: 25),
                      CityField,
                      SizedBox(height: 25),
                      AddressField,
                      SizedBox(height: 25),
                      Row(
                        children: [
                          Text("Gender :",style: TextStyle(fontSize: 12),),
                          SizedBox(height: 10),
                          Text("Male",style: TextStyle(fontSize: 12),),
                          Radio(value: "Male", groupValue: radioValue,
                              onChanged:(v){
                                setState(() {
                                  radioValue="Male";
                                });
                              }
                          ),
                          SizedBox(height: 10),
                          Text("Female",style: TextStyle(fontSize: 12),),
                          Radio(value: "Female", groupValue: radioValue,
                            onChanged:(v){
                              setState(() {
                                radioValue="Female";
                              });
                            }
                        ),
                        ],
                      ),
                      SizedBox(height: 25),

                            TextField(
                              controller: _dateController,
                              decoration: InputDecoration(
                                hintText: 'Select date of birth',
                                prefixIcon: Icon(Icons.calendar_today),
                              ),
                              readOnly: true,
                              onTap: () { _selectDate(context);},

                            ),
                      SizedBox(height: 25),


                      CustomButton(onTap:(){gotoChooseImage(context);} , text: '      NEXT      ',),



                    ],
                  ),
              ),
      ),
    ),
        ),
      ),
    );
  }
  gotoChooseImage(BuildContext context){
    if(user_name.text.toString().isNotEmpty){

      if(user_email.toString().isNotEmpty && user_email.text.toString().contains('@')){

        if(user_phone.toString().isNotEmpty && user_phone.text.toString().length>=9){

          if(user_country.toString().isNotEmpty ){

            if(user_city.toString().isNotEmpty ){

              if(user_address.toString().isNotEmpty ){

                if(radioValue.toString().isNotEmpty ){

                  if(_dateController.toString().isNotEmpty ){
                    //first phase information provided
                    //moving to next phase which is picture

                    Get.offAll(() =>  chooseAvartar(user_name: user_name.text.toString(), user_email: user_email.text.toString(), user_phone: user_phone.text.toString(), user_country: user_country.text.toString(), user_city: user_city.text.toString(), user_address: user_address.text.toString(), user_sex: radioValue, bob: _dateController.text.toString(),));

                  }else{
                    customSnackBar("Date of Birth field","Please provide your date of birth to proceed",Palette.error);
                  }

                }else{
                  customSnackBar("Sex field","Please provide your sex to proceed",Palette.error);
                }

              }else{
                customSnackBar("Address field","Please provide your city to proceed",Palette.error);
              }

            }else{
              customSnackBar("City field","Please provide your city to proceed",Palette.error);
            }

          }else{
            customSnackBar("Country field","Please provide your country to proceed",Palette.error);
          }

        }else{
          customSnackBar("Phone field","Please provide valid phone number to proceed",Palette.error);
        }

      }else{
        customSnackBar("Email field ","Please provide valid email to proceed",Palette.error);
      }

    }else{
      customSnackBar("Name field empty","Please provide your full name to proceed",Palette.error);
    }

  }

   Future<void> _selectDate(BuildContext context) async {
     final DateTime? picked = await showDatePicker(
       context: context,
       initialDate: DateTime.now(),
       firstDate: DateTime(1940),
       lastDate:DateTime(2450),
     );

     if (picked != null && picked != selectedDate)
       setState(() {
         selectedDate = picked;
         _dateController.text = "${picked.toLocal()}".split(' ')[0];
       });
   }
}
