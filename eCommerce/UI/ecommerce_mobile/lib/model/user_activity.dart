import 'package:ecommerce_mobile/model/Status.dart';
import 'package:ecommerce_mobile/model/activity.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_activity.g.dart';

@JsonSerializable()
class UserActivity {
  int id;
  int activityId;
  Activity? activity;
  int userId;
  User? user;
  Status status;
  String note;

  UserActivity(this.id,  this.note, this.activity, this.activityId, this.user, this.userId, this.status);
  factory UserActivity.fromJson(Map<String, dynamic> json) =>
      _$UserActivityFromJson(json);

  Map<String, dynamic> toJson() => _$UserActivityToJson(this);
}
