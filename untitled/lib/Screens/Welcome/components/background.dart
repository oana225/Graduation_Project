import 'package:flutter/material.dart';

class Background extends StatelessWidget {
  final Widget child;
  const Background({
    super.key, required this.child,
  });


  @override
  Widget build(BuildContext context) {
    //total height and width of screen
    Size size = MediaQuery.of(context).size;
    return Container(
      height: size.height,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          //bg1 settings
          Positioned(
            right: 0,
            bottom: 0,
            child: Image.asset(
              "assets/images/bg1.png",
              width: size.width * 2.3,
            ),
          ),
          child,
        ],
      ),
    );
  }
}
