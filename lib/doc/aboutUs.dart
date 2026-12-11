import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import '../responsive.dart';
import '../widget/video_player_widget.dart';

class AboutUsPage extends StatefulWidget {
  static const String routeName = '/AboutUsPage';

  static Route route() {
    return MaterialPageRoute(
      settings: RouteSettings(name: routeName),
      builder: (_) => AboutUsPage(),
    );
  }

  @override
  _AboutUsPageState createState() => _AboutUsPageState();
}

class _AboutUsPageState extends State<AboutUsPage> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/intro.mp4');
    _controller.addListener(() {
      setState(() {});
    });
    _controller.setLooping(true);
    _controller.initialize().then((_) {
      setState(() {});
    });
    _controller.setVolume(0.0);
    _controller.play();
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    Size size = MediaQuery.of(context).size;

    final List<Testimonial> testimonials = [
      Testimonial('Abigail Ahorlu',
          'I have been doing group susu in the traditional form before I came across this app. Before this app, i have to keep chasing the group leader for my money when its my turn and collecting contribution from member is hectic since member scattered all over and the leader has to move from one house to the order to collect the contributions from members but with this app, everything is done from the comfort my home. I am extremely satisfied with tis app. The customer support is excellent and the service itself is top-quality. I highly recommend it to anyone in need of a reliable and efficient group susu platforms.'),
      Testimonial('John Doe',
          'I was skeptical about app at first, but after using it for a few weeks I am pleasantly surprised. It is easy to use and customize, and it has saved me a lot of time and effort. I will definitely be using it again in the future.'),
      Testimonial('Bless Hukporti',
          'This app exceeded my expectations. Not only is it efficient, but it is also user friendly. I feel good about using it and will be recommending it to my friends and family.'),
    ];

    return Scaffold(
        appBar: AppBar(
          title: const Text('About Us',
              style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          elevation: 2.0,
          backgroundColor: Colors.deepPurple,
          leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Get.back();
              }),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
                left: kIsWeb ? size.width * 0.2 : 0,
                right: kIsWeb ? size.width * 0.2 : 0),
            child: Container(
              width: kIsWeb ? size.width * 0.6 : size.width,
              child: Column(
                children: [
                  //Name and Logo
                  Container(
                    width: screenWidth,
                    padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'SUSUJOINTS',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        SizedBox(height: 8),
                        VideoPlayerWidget(controller: _controller),
                      ],
                    ),
                  ),

                  //brief summary
                  Container(
                      width: screenWidth,
                      padding: EdgeInsets.all(8),
                      child: Text(
                        'Our company offers a wide range of high-quality group susu services to meet the needs of our customers.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      )),

                  //statement and values
                  Container(
                      width: screenWidth,
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mission Statement:',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Our mission is to provide high-quality group susu services to our customers.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Values:',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 8),
                          ListTile(
                            leading: Icon(
                              Icons.arrow_right,
                              color: Colors.deepPurple,
                            ),
                            title: Text(
                                'Customer satisfaction is our top priority'),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text('We strive for continuous improvement'),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'We value honesty and integrity in all our actions'),
                          ),
                          const ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text('24/7 customer support '),
                          ),
                        ],
                      )),

                  //why factor
                  Container(
                      width: screenWidth,
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 16),
                          Text(
                            'Why choose us:',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 8),
                          const ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'Our platform is widely supported and responsive in most country with easy interface for mobile and web'),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'Your funding is paid regularly into your account and available for withdrawal'),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'Our system uses the most secure https/ssl certificates to connect server and load content'),
                          ),
                          const ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'Our company is well-regulated and registered by SEC in accordance with Investment Company Act 1940'),
                          ),
                        ],
                      )),

                  //History and background
                  Container(
                      width: screenWidth,
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'History:',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 8),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'SUSUJOINTS is online financial platform for group susu developed by CodeVista LTD. It operate basically like the traditional form of susu where a group of people come together to contribute an agreed amount and the total disburse to one member at a time in a rotational manner until each member get funded. Then, its reset itself again'),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text('Founded in 2020'),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'Started as a small business with a few employees'),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'Grown into a successful and well-respected organization'),
                          ),
                        ],
                      )),

                  //products or service
                  Container(
                      width: screenWidth,
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ready to start saving with SusuJoint?',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 10),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'Download the app now from the Google Play Store or visit our website at www.susujoints.com '),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                'Register now by clicking the \'Register\' or \'Get started\' button and provide the required information. By doing so, you\'re not only taking control of your finances, but also investing in a brighter tomorrow for yourself and your loved ones.'),
                          ),
                          const ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text('Set up your payment method:'),
                          ),
                          Text(
                            'To ensure seamless transactions, please set up your payment method by following these steps:',
                            textAlign: isMobile(context)
                                ? TextAlign.center
                                : TextAlign.start,
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          Text(
                            '1. Click on the \'Set Payment Method\' button',
                            textAlign: isMobile(context)
                                ? TextAlign.center
                                : TextAlign.start,
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          Text(
                            '2. Choose your preferred payment option (e.g. mobile money, credit/debit card, bank transfer, etc.)',
                            textAlign: isMobile(context)
                                ? TextAlign.center
                                : TextAlign.start,
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          Text(
                            '3. Enter the required payment details',
                            textAlign: isMobile(context)
                                ? TextAlign.center
                                : TextAlign.start,
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          Text(
                            '4. Confirm your payment method by paying a one time account activation fee of GHS5.00. or \$0.5',
                            textAlign: isMobile(context)
                                ? TextAlign.center
                                : TextAlign.start,
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          Text(
                            'By setting up your payment method, you\'ll be able to make contributions and withdrawals easily and securely. If you need help, feel free to reach out to our support team!',
                            textAlign: isMobile(context)
                                ? TextAlign.center
                                : TextAlign.start,
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "Click the 'Create Group' button to:",
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          SizedBox(height: 10),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                "Easily set up and manage your Susu group"),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text("Invite  friends and family to join"),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                "Click susucoins from the main dashboard to get paid for watching ads and use these coins to fund group members or you can also fund from your wallet. This feature is not available on the web"),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                "Track contributions and balances in one place"),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text(
                                "Fund group members in rotational manner and reach your financial goals together"),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "Swap your assets for cash and withdraw to your bank account in just a few taps!",
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          SizedBox(height: 10),
                          ListTile(
                            leading: Icon(Icons.swap_horiz,
                                color: Colors.deepPurple),
                            title:
                                Text("Easily convert your assets to balance"),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_downward,
                                color: Colors.deepPurple),
                            title: Text(
                                "Withdraw your funds to your bank account"),
                          ),
                          ListTile(
                            leading: Icon(Icons.lock, color: Colors.deepPurple),
                            title: Text("Enjoy fast and secure transactions"),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "Important Note:",
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "A small processing fee of 5% will be deducted from your total assets for each swap. This fee helps us maintain a secure and efficient platform for your convenience.",
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "Withdraw Your Funds Easily!",
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Click the 'Withdrawal' button and get instant access to your money - no fees, no hassle!",
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text("Withdraw directly into your account"),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text("No hidden fees or charges"),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text("Fast and secure transactions"),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "Get your money when you need it. Click 'Withdrawal' now and enjoy the convenience!",
                            style: TextStyle(
                                fontSize: isDesktop(context) ? 16 : 16,
                                fontWeight: FontWeight.w300),
                          ),
                        ],
                      )),
                  //History and background
                  Container(
                      width: screenWidth,
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Payment Method:',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 8),
                          ListTile(
                            leading: Image.asset('assets/images/card.jpg',
                                height: 30, width: 30),
                            title:
                                Text('Credit card or Visa Card or MasterCard'),
                          ),
                          ListTile(
                            leading: Image.asset('assets/images/mtn.png',
                                height: 30, width: 30),
                            title: Text('MTN Mobile Money'),
                          ),
                          ListTile(
                            leading: Image.asset('assets/images/airtel.png',
                                height: 30, width: 30),
                            title: Text('Airtel Mobile Money'),
                          ),
                          ListTile(
                            leading: Image.asset('assets/images/vodafone.png',
                                height: 30, width: 30),
                            title: Text('Vodafone Cash'),
                          ),
                          ListTile(
                            leading: Image.asset('assets/images/tigo.jpg',
                                height: 30, width: 30),
                            title: Text('Tigo Cash'),
                          ),
                          ListTile(
                            leading: Image.asset('assets/images/mpesa.png',
                                height: 30, width: 30),
                            title: Text("M-PESA"),
                          ),
                          ListTile(
                            leading: Icon(Icons.mobile_screen_share_sharp,
                                color: Colors.deepPurple),
                            title: Text('Crypto Payment coming soon'),
                          ),
                        ],
                      )),
                  //awards
                  Container(
                      width: screenWidth,
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Awards:',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 8),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text('Best Startup Award 2020'),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text('Innovation of the Year 2021'),
                          ),
                          ListTile(
                            leading: Icon(Icons.arrow_right,
                                color: Colors.deepPurple),
                            title: Text('Customer Satisfaction Award 2022'),
                          ),
                        ],
                      )),

                  //Testimonials or reviews
                  Container(
                    width: screenWidth,
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Testimonials:',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  Container(
                    width: screenWidth,
                    padding: EdgeInsets.all(8),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: testimonials.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  testimonials[index].author,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  testimonials[index].text,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  //contact information
                  Container(
                      width: screenWidth,
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Contact Us:',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 8),
                          ListTile(
                            leading: Icon(Icons.location_on,
                                color: Colors.deepPurple),
                            title: Text('Viepe Togbui Sedro ST'),
                            subtitle: Text('Viepe VR,GH'),
                          ),
                          ListTile(
                            leading:
                                Icon(Icons.phone, color: Colors.deepPurple),
                            title: Text('(+233) 546343566'),
                          ),
                          ListTile(
                            leading:
                                Icon(Icons.email, color: Colors.deepPurple),
                            title: Text('codevist.ltd@gmail.com'),
                          ),
                        ],
                      )),

                  //social media
                  Container(
                      width: screenWidth,
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Follow Us:',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: 8),
                          ListTile(
                            leading: Icon(Icons.link, color: Colors.deepPurple),
                            title: Text('Whatsapp'),
                            onTap: () => launchUrl(Uri.parse(
                                'https://wa.me/+233546343566?text=I%20need%20help%20with%20susujoint')),
                          ),
                          ListTile(
                            leading: Icon(Icons.link, color: Colors.deepPurple),
                            title: Text('Facebook'),
                            onTap: () => launchUrl(Uri.parse(
                                'https://web.facebook.com/groups/susujoint/')),
                          ),
                          ListTile(
                            leading: Icon(Icons.link, color: Colors.deepPurple),
                            title: Text('Tiktok'),
                            onTap: () => launchUrl(
                                Uri.parse('https://tiktok.com/@codevista')),
                          ),
                          ListTile(
                            leading: Icon(Icons.link, color: Colors.deepPurple),
                            title: Text('X'),
                            onTap: () => launchUrl(
                                Uri.parse('https://www.x.com/susujoints')),
                          ),
                          ListTile(
                            leading: Icon(Icons.link, color: Colors.deepPurple),
                            title: Text('Linkedin'),
                            onTap: () => launchUrl(Uri.parse(
                                'https://linkedin.com/groups/13028444')),
                          ),
                          ListTile(
                            leading: Icon(Icons.link, color: Colors.deepPurple),
                            title: Text('Instagram'),
                            onTap: () => launchUrl(Uri.parse(
                                'https://instagram.com/codevista_ltd')),
                          ),
                        ],
                      )),
                ],
              ),
            ),
          ),
        ));
  }
}

class Testimonial {
  final String author;
  final String text;

  Testimonial(this.author, this.text);
}
