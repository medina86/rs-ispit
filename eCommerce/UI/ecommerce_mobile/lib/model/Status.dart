import 'package:json_annotation/json_annotation.dart';

enum Status{
  @JsonValue(0)
   Assigned,
  @JsonValue(1)

 InProgress,
  @JsonValue(2)

 Completed,
  @JsonValue(3)

 Cancelled
}