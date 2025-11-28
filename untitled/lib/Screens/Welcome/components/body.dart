import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:untitled/Screens/Login/login_screen.dart';
import 'package:untitled/Screens/Signup/signup_screen.dart';
import 'package:untitled/Screens/Welcome/components/background.dart';
import 'package:untitled/components/rounded_button.dart';
import 'package:untitled/constants.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    //total height and width of screen
    Size size = MediaQuery.of(context).size;
    return Background(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
            "Welcome to Savore",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
            SizedBox(height: size.height * 0.05,),
            SvgPicture.asset(
              "assets/icons/recipes.svg",
            height: size.height * 0.2,
            ),
            SizedBox(height: size.height * 0.05,),
            RoundedButton(text: "LOGIN",
              press: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context){
                      return LoginScreen();
                    },
                  ),
                );
              },
            ),
            RoundedButton(text: "SIGU UP",
              color: kPrimaryLightColor,
              textColor: Colors.black,
              press: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SignUpScreen();
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}



