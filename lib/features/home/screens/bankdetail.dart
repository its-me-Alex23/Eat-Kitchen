
import 'package:flutter/material.dart';


class BankDetail extends StatefulWidget {
  const BankDetail({super.key});

  @override
  State<BankDetail> createState() => _BankDetailState();
}

class _BankDetailState extends State<BankDetail> {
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


                        SizedBox(height: 20,),
                        Text("Bank Name",
                          style: TextStyle(
                            color: Color(0xff2e2e2e),
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 10,),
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
                          child: TextFormField(
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                                hintText: "Enter Your Bank Name",
                                hintStyle: TextStyle(
                                  color: Color(0xff9F9F9F),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.none,
                                ),
                                alignLabelWithHint: true,
                                contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                                labelStyle: TextStyle(
                                    color: Color(0xff9F9F9F),
                                    fontWeight: FontWeight.w400),
                                border: UnderlineInputBorder(),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.transparent, // Remove the border
                                  ),
                                ),

                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ))),
                            style: TextStyle(
                                color: Color(0xff9F9F9F), fontWeight: FontWeight.w500),
                          ),
                        ),

                        SizedBox(height: 20,),
                        Text("Account Number *",
                          style: TextStyle(
                            color: Color(0xff2e2e2e),
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 10,),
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
                          child: TextFormField(
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                                hintText: "Enter Account Number",
                                hintStyle: TextStyle(
                                  color: Color(0xff9F9F9F),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.none,
                                ),
                                alignLabelWithHint: true,
                                contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                                labelStyle: TextStyle(
                                    color: Color(0xff9F9F9F),
                                    fontWeight: FontWeight.w400),
                                border: UnderlineInputBorder(),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.transparent, // Remove the border
                                  ),
                                ),

                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ))),
                            style: TextStyle(
                                color: Color(0xff9F9F9F), fontWeight: FontWeight.w500),
                          ),
                        ),

                        SizedBox(height: 20,),
                        Text("Confirm Account Number *",
                          style: TextStyle(
                            color: Color(0xff2e2e2e),
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 10,),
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
                          child: TextFormField(
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                                hintText: "Enter Account Number",
                                hintStyle: TextStyle(
                                  color: Color(0xff9F9F9F),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.none,
                                ),
                                alignLabelWithHint: true,
                                contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                                labelStyle: TextStyle(
                                    color: Color(0xff9F9F9F),
                                    fontWeight: FontWeight.w400),
                                border: UnderlineInputBorder(),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.transparent, // Remove the border
                                  ),
                                ),

                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ))),
                            style: TextStyle(
                                color: Color(0xff9F9F9F), fontWeight: FontWeight.w500),
                          ),
                        ),

                        SizedBox(height: 20,),
                        Text("IFSC CODE *",
                          style: TextStyle(
                            color: Color(0xff2e2e2e),
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 10,),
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
                          child: TextFormField(
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                                hintText: "Enter IFSC CODE",
                                hintStyle: TextStyle(
                                  color: Color(0xff9F9F9F),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.none,
                                ),
                                alignLabelWithHint: true,
                                contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                                labelStyle: TextStyle(
                                    color: Color(0xff9F9F9F),
                                    fontWeight: FontWeight.w400),
                                border: UnderlineInputBorder(),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.transparent, // Remove the border
                                  ),
                                ),

                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ))),
                            style: TextStyle(
                                color: Color(0xff9F9F9F), fontWeight: FontWeight.w500),
                          ),
                        ),

                        SizedBox(height: 20,),
                        Text("Branch Name",
                          style: TextStyle(
                            color: Color(0xff2e2e2e),
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 10,),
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
                          child: TextFormField(
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                                hintText: "Enter Branch Name",
                                hintStyle: TextStyle(
                                  color: Color(0xff9F9F9F),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.none,
                                ),
                                alignLabelWithHint: true,
                                contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                                labelStyle: TextStyle(
                                    color: Color(0xff9F9F9F),
                                    fontWeight: FontWeight.w400),
                                border: UnderlineInputBorder(),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.transparent, // Remove the border
                                  ),
                                ),

                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ))),
                            style: TextStyle(
                                color: Color(0xff9F9F9F), fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              InkWell(
                // onTap: () {

                // },
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 15,left: 15,right: 15),
                  padding: EdgeInsets.only(top: 15,bottom: 15),

                  decoration: BoxDecoration(
                      color: Color(0xff58b368),
                      borderRadius: BorderRadius.circular(15)
                  ),

                  child: Center(
                    child: Text("Save",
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
              const SizedBox(width: 15,),
              const Text(
                'Bank Details',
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
