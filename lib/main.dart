
// ignore_for_file: use_super_parameters, sized_box_for_whitespace, avoid_print

import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      home: Proj1(),
    );
  }
}

class Proj1 extends StatefulWidget {
  const Proj1({super.key});

  @override
  State<Proj1> createState() => _Proj1State();
}

class _Proj1State extends State<Proj1> {

List bat =  [
{
      "line1": "0- لا تشكُ للناسِ جرحاً أنتَ صاحبهُ",
      "line2": "لا يؤلمُ الجرحَ إلا منْ به ألمُ"
    },
    {
      "line1": "1- شَكْوَاكَ لِلنَّاسِ يا ابنَ النَّاس منْقصَةٌ",
      "line2": "ومَن مِنَ النَّاسِ صَاحِ مَا بِهِ سَقَمُ"
    },

    {
      "line1": "2- فَإِنْ شَكَوْتَ لِمَنْ طَابَ الزَّمَانُ لَهُ",
      "line2": "عَيْنَاكَ تَغْلِي وَمَنْ تَشْكُو لَهُ صَنَمُ"
    },
    {
      "line1": "3- وَإِذَا شَكَوْتَ لِمَنْ شَكْوَاكَ تُسْعِدُهُ",
      "line2": "حُمْرُ الدَّلائلِ مَهْمَا أهْلُها كَتمُوا"
    },
    {
      "line1": "4-فالهمُّ كالسّيْلِ والأحزان زاخِرَةٌ",
      "line2": "أم التعازى بديل ان هو العلمُ"
    },
    {
      "line1": "5-من يندب الحظ يطفئ عين همته",
      "line2": "لاعين للحظ أن لم تبصر الهمم"
    },
    {
      "line1": "6-وَمِنْ سِوَى اللهِ نَأْوِي تَحْتَ سِدْرَتِهِ",
      "line2": "وَنَسْتَغِيثُ بِهِ عَوِّنَا وَنَعْتَصِمُ"
    },
    {
      "line1": "7-كُن فَيْلَسُوفًَا ترى أنَّ الجميعَ هُنَا",
      "line2": "يتقاتلون على عَدَمٍ وهُم عَدَمُ!!"
    },


];


int myIndex = 0; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
   body: Container(
    width: double.infinity,
     child: Column( 
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment:CrossAxisAlignment.center,
     children: [
     Text(  
      bat  [myIndex] ["line1"], 
     style: TextStyle(fontSize: 25,color: Colors.deepPurpleAccent,fontWeight:FontWeight.bold ),),
     SizedBox(height: 30,),
      Text( 
        bat  [myIndex] ["line2"], 
     style: TextStyle(fontSize: 25,color: Colors.deepPurpleAccent,fontWeight:FontWeight.bold),),

     SizedBox(height: 30,),
     Row(
      
      mainAxisAlignment: MainAxisAlignment.center,
     children: [
      FloatingActionButton(
        onPressed: () {
          setState(() {
           if (myIndex==0) {
             myIndex= bat.length-1;
           } else {
             myIndex--;
           }
          });
          },
       child:Icon(Icons.arrow_left,
       size: 50,), 
      ),
                SizedBox(width: 30,),

         FloatingActionButton(onPressed:  () {
         
          setState(() {
           if ( myIndex == bat.length-1) {
                myIndex =0 ;          } else {
             myIndex ++; 
           }
          });

         },
         child:Icon(Icons.arrow_right,
       size: 50,), ),
     ],
     
     
     ),
     ],
     
     
     ),
   ),

    );
  }
}