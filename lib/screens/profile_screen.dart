
import 'package:flutter/material.dart';

import '../custom_widgets/custom_log_out_widget.dart';
import '../services/models/album.dart';
import '../utils/constant_manager.dart';
import '../utils/text_styles.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
Album?  album;
// getAlbum()async{
//   album =   fetchAlbum();
// }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
           appBar:  AppBar(
             title:  const Text(ConstantManager.profileTitle,style: TextStyles.profile,),
             centerTitle: true,
           ),
      body:   Padding(
        padding:  EdgeInsets.all(16),
        child: Column(

          children: [
            const Center(
             child: CircleAvatar(
               backgroundColor: Colors.cyan,
               radius: 80,
               child: Icon(Icons.person,size: 100,color: Colors.white,),
             ),
           ),
          const   SizedBox(height: 10,),
         const     Text(ConstantManager.myName,style: TextStyles.name,),
          const    SizedBox(height: 20,),
              CustomLogOutWidget(),

          ],
        ),
      ),
    );
  }
}
