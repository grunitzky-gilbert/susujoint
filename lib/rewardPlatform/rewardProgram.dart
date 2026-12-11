import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/palette.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
//adUnitId: 'ca-app-pub-8920095513811349~6860490303',

class AdRewardApp extends StatefulWidget {
  @override
  _AdRewardAppState createState() => _AdRewardAppState();
}

class _AdRewardAppState extends State<AdRewardApp> {
   RewardedAd? _rewardedAd;
  double _coins = 0.0;
   static final AdRequest request = AdRequest(
     keywords: <String>['foo', 'bar'],
     contentUrl: 'http://foo.com/bar.html',
     nonPersonalizedAds: true,
   );
  @override
  void initState() {
    super.initState();
    FirebaseFirestore.instance.collection("susucoins").doc(FirebaseAuth.instance.currentUser?.uid.toString()).get().then((value) {
      if(value.exists){
        var pf=value.data()!;
        setState(() {
          _coins = pf['susucoins'];
        });
      }

    });
    _loadRewardedAd();
  }

  void _loadRewardedAd() {
     RewardedAd.load(
        adUnitId: 'ca-app-pub-8920095513811349/2471018261',
        request: request,
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (RewardedAd ad) {
            print('$ad loaded.');
            _rewardedAd = ad;
            //_numRewardedLoadAttempts = 0;
          },
          onAdFailedToLoad: (LoadAdError error) {
            print('RewardedAd failed to load: $error');
           // _rewardedAd = null;
             _loadRewardedAd();
          },

        ));

  }
   void _showRewardedAd() {
     if (_rewardedAd == null) {
       print('Warning: attempt to show rewarded before loaded.');
       return;
     }
     _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
       onAdShowedFullScreenContent: (RewardedAd ad) =>
           print('ad onAdShowedFullScreenContent.'),
       onAdDismissedFullScreenContent: (RewardedAd ad) {
         print('$ad onAdDismissedFullScreenContent.');
         ad.dispose();
         _loadRewardedAd();
       },
       onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
         print('$ad onAdFailedToShowFullScreenContent: $error');
         ad.dispose();
         _loadRewardedAd();
       },
     );
     _rewardedAd!.setImmersiveMode(true);
     _rewardedAd!.show(
         onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
           customSnackBar("You earn a reward","0.60 pesewas has been rewarded to your susucoins wallet ",Palette.success);
           _rewardUser();
           print('$ad with reward $RewardItem(${reward.amount}, ${reward.type})');
         });
     _rewardedAd = null;
     _loadRewardedAd();
   }




  void _rewardUser() {
    FirebaseFirestore.instance.collection("susucoins").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
      "susucoins":_coins+0.6,
    }).whenComplete(() {
      setState(() {
        _coins += 0.6;
      });
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Get SusuCoins"),
        backgroundColor:  Colors.deepPurple,
        leading: IconButton( icon: Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('SusuCoins GHS: $_coins'),
            SizedBox(height: 20),
            CustomButton(onTap:(){_showRewardedAd();} , text: 'Watch Ad',),
          ],
        ),
      ),
    );
  }
}
