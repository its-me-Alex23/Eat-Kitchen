
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../helper/route_helper.dart';


class PartnerWithUs extends StatefulWidget {
  const PartnerWithUs({super.key});

  @override
  State<PartnerWithUs> createState() => _PartnerWithUsState();
}

class _PartnerWithUsState extends State<PartnerWithUs> {
  String dropdownvalue1 = 'Male';
  var items1 =  ['Male','Female'];

  String dropdownvalue2 = 'Yes';
  var items2 =  ['Yes','No'];

  String dropdownvalue5 = '100-500';
  var items5 =  ['100-500','10-50'];

  String dropdownvalue4 = 'Wedding';
  var items4 =  ['Wedding','Temple Function'];

  String dropdownvalue3 = 'Select your Breed';
  var items3 =  ['Select your Breed','Dog','Cat'];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(65.0),
            child: AppBar(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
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

                        Center(child: Image.asset("assets/image/3.png")),
                        SizedBox(height: 10,),
                        Center(
                          child: Text("New Kitchen Partner",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 10,),
                        Center(
                          child: Text("Keeping these documents ready would ensure a quick filling of the onborading form.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xff616161),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        SizedBox(height: 70,),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.only(left: 15,right: 15,),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              width: 1,
                              color: Color(0xffe2e2e2),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 15,),
                              Text("Document Required",
                                style: TextStyle(
                                  color: Color(0xff9F9F9F),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              SizedBox(height: 10,),
                              Row(
                                children: [
                                  Container(
                                    width: 23,height: 23,
                                    decoration:BoxDecoration(
                                       color: Color(0xff58b368),
                                      borderRadius: BorderRadius.circular(50)
                                    ),
                                    child: Center(
                                      child: Text(
                                        "1",style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,fontWeight: FontWeight.w500
                                      ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10,),
                                  Text("FSSAI Lincense",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10,),

                              Row(
                                children: [
                                  Container(
                                    width: 23,height: 23,
                                    decoration:BoxDecoration(
                                        color: Color(0xff58b368),
                                        borderRadius: BorderRadius.circular(50)
                                    ),
                                    child: Center(
                                      child: Text(
                                        "2",style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,fontWeight: FontWeight.w500
                                      ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10,),
                                  Text("Aadhar",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10,),


                              Row(
                                children: [
                                  Container(
                                    width: 23,height: 23,
                                    decoration:BoxDecoration(
                                        color: Color(0xff58b368),
                                        borderRadius: BorderRadius.circular(50)
                                    ),
                                    child: Center(
                                      child: Text(
                                        "3",style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,fontWeight: FontWeight.w500
                                      ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10,),
                                  Text("Bank Details",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 15,),
                            ],
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(RouteHelper.getRestaurantRegistrationRoute());
                },
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 15,left: 15,right: 15),
                  padding: EdgeInsets.only(top: 15,bottom: 15),

                  decoration: BoxDecoration(
                      color: Color(0xff58b368),
                      borderRadius: BorderRadius.circular(15)
                  ),

                  child: Center(
                    child: Text("Get Start",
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
                'Partner with us',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.black, fontSize: 15),
              ),
          
            ],
          ),
        ),
      ],
    );
  }

}
