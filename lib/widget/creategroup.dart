import 'package:susujoints/theme/colors.dart';
import 'package:flutter/material.dart';

class CreateroupCard extends StatelessWidget {
  const CreateroupCard({Key? key, required this.balance}) : super(key: key);
  final String balance;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 150,
          width: 120,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(5),
            boxShadow: [
              BoxShadow(
                color: AppColor.shadowColor.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 1,
                offset: Offset(1, 1), // changes position of shadow
              ),
            ],
          ),
          child: _buildBalance(),
        ),
        Positioned(top: 100, left: 0, right: 0, child: _buildAddButton())
      ],
    );
  }

  Widget _buildBalance() {
    return Column(
      children: [
        const SizedBox(
          height: 25,
        ),

        Text(
          balance,
          style: TextStyle(
            color: AppColor.secondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildAddButton() {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColor.secondary,
        shape: BoxShape.circle,
        border: Border.all(),
      ),
      child:balance== "JOIN GROUP" ?Icon(Icons.join_full) :Icon(Icons.create_new_folder),
    );
  }
}
