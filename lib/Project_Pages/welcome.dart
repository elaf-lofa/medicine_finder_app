import 'package:flutter/material.dart';



class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return 

    Scaffold(

      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        padding: EdgeInsets.only(top: 100),
       
         decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [
            Colors.black, Colors.white
                
            ],
          ),
        ),
        child: Column(
        //  mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(image: AssetImage('Assets/shop_1.png'),
            fit: BoxFit.cover,
            width: 300, height: 300,),

            SizedBox(height: MediaQuery.of(context).size.height/10),

            Text('Welcome', style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,)),
              SizedBox(height: MediaQuery.of(context).size.height/20,),
            TextButton(
              onPressed: (){
                //Navigator.of(context).push( MaterialPageRoute(builder: (context) => LogIn()));
                
              },
                   style: ButtonStyle(
                   shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                   RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(12),
                   side: BorderSide(
                      color: Colors.white10,
                     width: 2,
                    ),
                    ),    
                ), 
                   padding: WidgetStateProperty.all<EdgeInsets>(
                   EdgeInsets.symmetric(horizontal: 24, vertical: 12),),
                   minimumSize: WidgetStateProperty.all<Size>(Size(200, 50)),
              ),
              child: 
                 Text('Log In',
                 style: TextStyle( fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,)),
              ),
              
             SizedBox(height: MediaQuery.of(context).size.height/20,),

            TextButton(
                     
              onPressed: (){
              //  Navigator.of(context).push( MaterialPageRoute(builder: (context) => SignIn()));
                
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                   RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(12),
                   side: BorderSide(
                     color: Colors.amber,
                     width: 2,
                    ),
                    ),    
                ), 
                  padding: WidgetStateProperty.all<EdgeInsets>(
                   EdgeInsets.symmetric(horizontal: 24, vertical: 12),),
                
                 minimumSize: WidgetStateProperty.all<Size>(Size(200, 50)),
              ),
              child: 
              Text('Sign In',
              style: TextStyle( fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,) ,)),
            
          ],
        
        ),
      ),

    );
  }
}