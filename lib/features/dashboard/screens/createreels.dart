
// ignore_for_file: avoid_print, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'dart:io';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../api/http_client.dart';
import '../../../util/app_constants.dart';
import 'dashboard_screen.dart';
import 'package:get/get.dart';

class CreateReels extends StatefulWidget {
  const CreateReels({super.key});

  @override
  State<CreateReels> createState() => _CreateReelsState();
}

class _CreateReelsState extends State<CreateReels> {

  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;


  late File videoFile;

   bool btnLoading = false;

  var videoName = '';

  Future<bool> isVideoSizeValid(File file, int maxSizeInBytes) async {
    try {
      int fileSize = await file.length();
      return fileSize <= maxSizeInBytes;
    } catch (e) {
      print('Error while checking image size: $e');
      return false; // Return false in case of any error
    }
  }

  Future<void> handlePicVideo() async {
    int maxSizeInBytes = 2 * 1024 * 1024; // 2 MB
    var pickedFile = await ImagePicker().pickVideo(source: ImageSource.gallery);
    if (pickedFile != null) {
      String videoPath = pickedFile.path;
      bool isValid = await isVideoSizeValid(File(pickedFile.path),maxSizeInBytes);
      if(isValid) {
        setState(() {
          videoFile =  File(pickedFile.path);
          videoName = videoPath.split('/').last; // Get the file name from the path
          // You might need to adjust this based on your platform (iOS/Android)

          _controller = VideoPlayerController.file(videoFile);

          // Initialize the controller and store the Future for later use.
          _initializeVideoPlayerFuture = _controller.initialize();

          // Use the controller to loop the video.
          _controller.setLooping(true);

          _controller.play();
        });
      }else {
        Fluttertoast.showToast(
            msg: 'Video Size With In 2MP!',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0
        );
      }

    } else {
      // User canceled the picker
    }
  }


  @override
  initState() {
    super.initState();
    // _controller = VideoPlayerController.network(
    //     'https://eat.vrikshatech.in/storage/app/public/restaurant/reels/hymH4OPBHL-1711782405.mp4');
    // _initializeVideoPlayerFuture = _controller.initialize();
    // _controller.setLooping(true);
    //
    // setState(() {
    //   _controller.play();
    // });
  }



  Future<void> handleSaveVideo() async {

    setState((){
      btnLoading = true;
    });

    HttpApiClient().postMultipartData(AppConstants.postReels,videoFile).then((value){


      if(value['status'] == 200) {
        Fluttertoast.showToast(
            msg: value['message'] ?? "Successfull!",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0
        );
        Get.off(() => const DashboardScreen(pageIndex: 2));
      }else {
        Fluttertoast.showToast(
            msg: value['message'] ?? "Somthing went wrong!",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0
        );
      }

      setState(() {
        btnLoading = false ;
      });

    }).catchError((onError){
      setState(() {
        btnLoading = false ;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(65.0),
            child: AppBar(
              backgroundColor: Colors.white,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft:
                  Radius.circular(30.0),
                  bottomRight:
                  Radius.circular(30.0),
                ),
              ),
              leading: Container(),
              elevation: 0,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(30.0),
                    bottomLeft: Radius.circular(30.0),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xfff0f0f0),
                      offset: Offset(0, 2),
                      blurRadius: 2.0,
                      spreadRadius: 2.0,
                    ),
                  ],
                ),
                child: Center(child: header()),
              ),
            ),
          ),

          body:  Column(
            children: [
              Expanded(
                child: SingleChildScrollView(

                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20,),
                        Text("Upload Video*",
                          style: TextStyle(
                            color: Color(0xff2e2e2e),
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 10,),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.only(left: 15,right: 10,top: 10,bottom: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              width: 1,
                              color: Color(0xffe2e2e2),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                 width:200,
                                child: Text(
                                  videoName != '' ? videoName.toString() :  "Upload Video",
                                  style: TextStyle(
                                  color: Color(0xff9F9F9F),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(left: 8,right: 10,top: 5,bottom: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                    color: Color(0xffedf7ee),
                                  border: Border.all(
                                    width :1,
                                    color: Color(0xffa2d5ab)
                                  )
                                ),
                                child: InkWell(
                                  onTap: ()=> handlePicVideo(),
                                  child: Row(
                                    children: [
                                      Image.asset("assets/image/7.png",width: 18,height: 20,),
                                     SizedBox(width: 2,),
                                      Text("Upload",
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xff58b368),
                                          fontWeight: FontWeight.w500
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),

                        // SizedBox(height: 20,),
                        // Text("Write Caption",
                        //   style: TextStyle(
                        //     color: Color(0xff2e2e2e),
                        //     fontWeight: FontWeight.w500,
                        //     fontSize: 13,
                        //   ),
                        // ),
                        // SizedBox(height: 10,),
                        // Container(
                        //   width: double.infinity,
                        //   padding: EdgeInsets.only(left: 15,right: 15,),
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(10),
                        //     border: Border.all(
                        //       width: 1,
                        //       color: Color(0xffe2e2e2),
                        //     ),
                        //   ),
                        //   child: TextFormField(
                        //     maxLines: 4,
                        //     keyboardType: TextInputType.phone,
                        //     decoration: InputDecoration(
                        //         hintText: "Caption...",
                        //         hintStyle: TextStyle(
                        //           color: Color(0xff9F9F9F),
                        //           fontSize: 13,
                        //           fontWeight: FontWeight.w400,
                        //           decoration: TextDecoration.none,
                        //         ),
                        //         alignLabelWithHint: true,
                        //         contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                        //         labelStyle: TextStyle(
                        //             color: Color(0xff9F9F9F),
                        //             fontWeight: FontWeight.w400),
                        //         border: UnderlineInputBorder(),
                        //         enabledBorder: UnderlineInputBorder(
                        //           borderSide: BorderSide(
                        //             color: Colors.transparent, // Remove the border
                        //           ),
                        //         ),
                        //
                        //         focusedBorder: UnderlineInputBorder(
                        //             borderSide: BorderSide(
                        //               color: Colors.transparent,
                        //             ))),
                        //     style: TextStyle(
                        //         color: Color(0xff9F9F9F), fontWeight: FontWeight.w500),
                        //   ),
                        // ),


                        SizedBox(
                          height: 20,
                        ),

                        videoName != '' ?
                        Column(
                          children: <Widget>[
                            FutureBuilder(
                                future: _initializeVideoPlayerFuture,
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState == ConnectionState.done) {
                                    // If the VideoPlayerController has finished initialization, use
                                    // the data it provides to limit the aspect ratio of the video.
                                    return AspectRatio(
                                      aspectRatio: _controller.value.aspectRatio,
                                      // Use the VideoPlayer widget to display the video.
                                      child: VideoPlayer(_controller),
                                    );
                                  } else {
                                    // If the VideoPlayerController is still initializing, show a
                                    // loading spinner.
                                    return Center(child: CircularProgressIndicator());
                                  }
                                },
                              ),
                          ],
                        ) : Container(),
                      ],
                    ),
                  ),
                ),
              ),

              InkWell(
                onTap: () {
                  btnLoading ? null :  handleSaveVideo();
                },
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 15,left: 15,right: 15),
                  padding: EdgeInsets.only(top: 15,bottom: 15),

                  decoration: BoxDecoration(
                      color: Color(0xff58b368),
                      borderRadius: BorderRadius.circular(15)
                  ),

                  child: btnLoading ?
                   Center(child: SizedBox( width: 18, height: 18, child: CircularProgressIndicator(color: Colors.white)))
                      :  Center(
                    child: Text("Post",
                      style: TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )

      ),
    );
  }

  Widget header() {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15.0, right: 15),
          child: Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Image.asset(
                    "assets/image/11.png",
                    height: 25,
                    width: 22,
                  ),
                ),
                SizedBox(width: 15,),
                Text(
                  'Create Reel',
                  style: TextStyle(
                      fontWeight: FontWeight.w600, color: Colors.black, fontSize: 15),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

}
