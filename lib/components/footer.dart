import 'package:flutter/material.dart';
import '../constants.dart';
import '../responsive.dart';
import 'package:url_launcher/url_launcher.dart';


class Footer extends StatelessWidget {
  const Footer({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return (!isMobile(context)) ? DesktopFooter() : MobileFooter();
  }
}

class DesktopFooter extends StatelessWidget {
  const DesktopFooter({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: <Widget>[
          Expanded(
              flex: 1,
              child: Text(
                'All Right Reserved',
                style: TextStyle(fontSize: 10),
              )),
          Expanded(
              flex: 2,
              child: Row(
                children: <Widget>[
                  NavItem(
                    title: 'Tiktok',
                    tapEvent: () {
                      launchUrl(Uri.parse('https://tiktok.com/@codevista'));
                    },
                  ),
                  NavItem(
                    title: 'Facebook',
                    tapEvent: () {
                      launchUrl(Uri.parse('https://web.facebook.com/groups/susujoint/'));
                    },
                  ),
                  NavItem(
                    title: 'Linkedin',
                    tapEvent: () {
                      launchUrl(Uri.parse('https://linkedin.com/groups/13028444'));

                    },
                  ),
                  NavItem(
                    title: 'X',
                    tapEvent: () {
                      launchUrl((Uri.parse('https://www.x.com/susujoints')));

                    },
                  ),
                  NavItem(
                    title: 'Instagram',
                    tapEvent: () {
                      launchUrl(Uri.parse('https://instagram.com/codevista_ltd'));
                      },
                  ),

                ],
              )),
        ],
      ),
    );
  }
}

class MobileFooter extends StatelessWidget {
  const MobileFooter({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Column(
        children: <Widget>[
          Text(
            'All Right Reserved',
            style: TextStyle(fontSize: 10),
          ),
         Container (
             width:MediaQuery.of(context).size.width*1.0,
             child:Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              NavItem(
                title: 'Tiktok',
                tapEvent: () {
                  launchUrl(Uri.parse('https://tiktok.com/@susujoint.com'));
                },
              ),
              NavItem(
                title: 'Facebook',
                tapEvent: () {
                  launchUrl(Uri.parse('https://web.facebook.com/groups/susujoint/'));
                },
              ),
              NavItem(
                title: 'Linkedin',
                tapEvent: () {
                  launchUrl(Uri.parse('https://linkedin.com/groups/13028444'));

                },
              ),
              NavItem(
                title: 'X',
                tapEvent: () {
                  launchUrl((Uri.parse('https://www.x.com/susujoints')));

                },
              ),
              NavItem(
                title: 'Instagram',
                tapEvent: () {
                  launchUrl(Uri.parse('https://instagram.com/codevista_ltd'));
                },
              ),

            ],
          )
         ),

        ],
      );
  }
}

class NavItem extends StatelessWidget {
  const NavItem({Key? key, required this.title, required this.tapEvent})
      : super(key: key);

  final String title;
  final GestureTapCallback tapEvent;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: tapEvent,
      hoverColor: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          title,
          style: TextStyle(color: Colors.black, fontSize: 12),
        ),
      ),
    );
  }
}
