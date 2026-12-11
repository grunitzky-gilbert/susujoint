import 'package:flutter/material.dart';

class ItemCard extends StatelessWidget {

  ItemCard({required this.title,required this.color, this.rightWidget,required this.callback,  this.textColor,this.art});
  final IconData? art;
  final Color color;
  final Color? textColor;
  final String title;
  final Widget? rightWidget;
  final VoidCallback callback;

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      child: Container(
        height: 60,
        color: color,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Icon(art ,size: 20.0,color:Colors.deepPurple),
            Container(
              padding: const EdgeInsets.only(left: 3),
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: textColor,
                  ),
                ),

            ),
            Container(
              padding: const EdgeInsets.only(right: 10),
              child: rightWidget,
            )
          ],
        ),
      ),
      onTap: (){callback();},
    );
  }
}
