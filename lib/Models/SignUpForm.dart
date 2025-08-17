import 'package:flutter/material.dart';

class SignUpForm {
  SignUpForm(
      {@required this.firstName,
      @required this.lastName,
      @required this.email,
      @required this.password,
      @required this.confirmPassword});

  String? firstName;
  String? lastName;
  String? email;
  String? password;
  String? confirmPassword;

  // factory Ad.fromJson(JsonData, JsonData1) {
  //   return Ad(
  //     id: JsonData["_id"],
  //     Start_Time: JsonData["Start_Time"],
  //     // User_id: JsonData1["_id"],
  //     details: JsonData["details"],
  //     type: JsonData["Type"],
  //     UserFirstName: JsonData['User_id']["First_Name"] != null
  //         ? JsonData['User_id']["First_Name"]
  //         : null,
  //     UserLastName: JsonData['User_id']["Last_Name"] != null
  //         ? JsonData['User_id']["Last_Name"]
  //         : null,
  //     // image: JsonData["image"],
  //     // rating: JsonData["rating"] != null
  //     //     ? RateModel.fromJson(JsonData["rating"])
  //     //     : null);
  //   );
  // }
}
