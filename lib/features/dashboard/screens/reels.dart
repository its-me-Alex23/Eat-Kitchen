
// ignore_for_file: deprecated_member_use, sized_box_for_whitespace, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../api/http_client.dart';
import '../../../helper/route_helper.dart';
import '../../notification/controllers/notification_controller.dart';
import 'createreels.dart';


class Reels extends StatefulWidget {
  const Reels({super.key});

  @override
  State<Reels> createState() => _ReelsState();
}

class _ReelsState extends State<Reels> {
  String dropdownvalue1 = 'Male';
  var items1 =  ['Male','Female'];

  String dropdownvalue2 = 'Yes';
  var items2 =  ['Yes','No'];


  final PageController _controller = PageController();


  bool pageLoading = false;

  var reels = {};


  late VideoPlayerController _controller2;
  late Future<void> _initializeVideoPlayerFuture;




  @override
  initState(){
    super.initState();

    setState(() {
      pageLoading = true;
    });
    HttpApiClient().get('/api/v1/vendor/get/reel').then((value) {
      setState(() {
        reels = value;
        pageLoading = false;
      });

      _controller2 = VideoPlayerController.network(
          value['reel'] ?? '');
      _initializeVideoPlayerFuture = _controller2.initialize();
      _controller2.setLooping(true);

      setState(() {
        _controller2.play();
      });
    }).catchError((onError){
      setState(() {
        pageLoading = false;
      });
    });
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: pageLoading  ?    Center(
          child: CircularProgressIndicator(
            color: Colors.green,
          ),
        )  :  reels.isNotEmpty ?   Stack(
          children: [
            PageView(
              scrollDirection: Axis.vertical,
              controller: _controller,
              physics: const BouncingScrollPhysics(),
              reverse: true,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width ,
                  height: MediaQuery.of(context).size.height,
                  child: Stack(
                    children: [
                      // Image.asset("assets/image/63.png",width: MediaQuery.of(context).size.width,fit: BoxFit.cover,height: MediaQuery.of(context).size.height,),
                      FutureBuilder(
                        future: _initializeVideoPlayerFuture,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.done) {
                            return VideoPlayer(_controller2 );
                          } else {
                            return Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                        },
                      ),

                       Positioned(
                        top: 0,
                        right: 0,
                        left: 0,
                        bottom: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent, // This will be transparent at the top
                                Colors.black.withOpacity(0.9), // Black color with 0.6 opacity at the bottom
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                        width:50,
                                        height: 50,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(50),
                                        ),
                                        child: Center(child: ClipRRect(
                                            borderRadius: BorderRadius.circular(50),
                                            child: reels['logo'] != null ?  Image.network(reels['logo'],
                                              errorBuilder: (context, error, stack) {
                                                if (error is NetworkImageLoadException && error.statusCode == 404) {
                                                  return Image.asset('assets/image/placeholder.jpg',
                                                    width: 45,
                                                    height: 45,
                                                    fit: BoxFit.cover,);
                                                }
                                                return Image.asset('assets/image/placeholder.jpg',
                                                  width: 45,
                                                  height: 45,
                                                  fit: BoxFit.cover,
                                                );
                                              },
                                              width: 45,height: 45,fit: BoxFit.cover,)  :  Image.asset("assets/image/placeholder.jpg",width: 45,height: 45,fit: BoxFit.cover,)))),
                                    SizedBox(width: 20,),
                                    Text(reels['name'],style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600
                                    ),),
                                  ],
                                ),
                                SizedBox(height: 15,),
                                // Text("We are automatically detecting a SMS send to your mobile number ******7412",style: TextStyle(
                                //     color: Color(0xffb4b1b0),
                                //     fontSize: 13,
                                //     fontWeight: FontWeight.w400
                                // ),)
                              ],
                            ),
                          )),
                      Positioned(
                        right: 15,
                          bottom: 15,
                        child:  InkWell(
                          onTap: () {
                            Navigator.push(
                                context, MaterialPageRoute(builder: (context) => CreateReels()));
                          },
                          child: Container(
                            padding: EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                            decoration: BoxDecoration(
                              color: Color(0xff58b368),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: [
                                Image.asset("assets/image/29.png",width: 15,height: 15,fit: BoxFit.cover,),
                                SizedBox(width: 5,),
                                const Text("Create",style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400
                                ),),
                              ],
                            )),
                        ),)
                    ],
                  ),
                ),
              ],
            ),
            Container(
              height: 55,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(25.0),
                  bottomLeft: Radius.circular(25.0),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 15),
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Reels',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, color: Colors.black, fontSize: 16),
                      ),


                      InkWell(
                        onTap: () => Get.toNamed(RouteHelper.getNotificationRoute()),
                        child: GetBuilder<NotificationController>(
                            builder: (notificationController) {
                              bool hasNewNotification = false;
                              if (notificationController.notificationList != null) {
                                hasNewNotification =
                                    notificationController.notificationList!.length !=
                                        notificationController.getSeenNotificationCount();
                              }
                              return Stack(children: [
                                Image.asset("assets/image/28.png",width: 20,height: 30,fit: BoxFit.cover,),
                                hasNewNotification
                                    ? Positioned(
                                    top: 0,
                                    right: 0,
                                    child: Container(
                                      height: 10,
                                      width: 10,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffff3030),
                                        shape: BoxShape.circle,
                                      ),
                                    ))
                                    : const SizedBox(),
                              ]);
                            }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ) :  Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => CreateReels()));
              },
              child: Center(
                child: Container(
                  width: 130,
                    padding: EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                    decoration: BoxDecoration(
                      color: Color(0xff58b368),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Image.asset("assets/image/29.png",width: 15,height: 15,fit: BoxFit.cover,),
                        SizedBox(width: 5,),
                        const Text("Create Reel" ,style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w400
                        ),
                        overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ],
                    )),
              ),
            )
          ],
        ),
      ),
    );
  }

// Widget header() {
//   return Stack(
//     children: [
//       Padding(
//         padding: const EdgeInsets.only(left: 15.0, right: 15),
//         child: Container(
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   InkWell(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },
//                     child: Image.asset(
//                       "assets/image/16.png",
//                       height: 35,
//                       width: 32,
//                     ),
//                   ),
//                   SizedBox(width: 15,),
//                   Text(
//                     'Reels',
//                     style: TextStyle(
//                         fontWeight: FontWeight.w600, color: Colors.black, fontSize: 16),
//                   ),
//
//                 ],
//               ),
//               InkWell(
//                 child: GetBuilder<NotificationController>(
//                     builder: (notificationController) {
//                       return Stack(children: [
//                         Image.asset("assets/image/6.png",width: 30,height: 30,),
//                         notificationController.hasNotification
//                             ? Positioned(
//                             top: 0,
//                             right: 0,
//                             child: Container(
//                               height: 10,
//                               width: 10,
//                               decoration: BoxDecoration(
//                                 color: Color(0xffff0000),
//                                 shape: BoxShape.circle,
//                                 border: Border.all(
//                                     width: 1,
//                                     color: Theme.of(context).cardColor),
//                               ),
//                             ))
//                             : const SizedBox(),
//                       ]);
//                     }),
//                 onTap: () => Get.toNamed(RouteHelper.getNotificationRoute()),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ],
//   );
// }

}
