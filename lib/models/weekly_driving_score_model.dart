import 'package:connexistechnologies/models/total_driving_score_model.dart';
import 'package:connexistechnologies/models/violations_model.dart';
import 'package:connexistechnologies/models/week_driving_score_model.dart';

class WeeklyDrivingScoreModel {
  WeekDrivingScoreModel weekDrivingScore1;
  WeekDrivingScoreModel weekDrivingScore2;
  WeekDrivingScoreModel weekDrivingScore3;
  WeekDrivingScoreModel weekDrivingScore4;
  TotalDrivingScoreModel totalDrivingScore;
  ViolationModel violationModel;

  WeeklyDrivingScoreModel({
    required this.weekDrivingScore1,
    required this.weekDrivingScore2,
    required this.weekDrivingScore3,
    required this.weekDrivingScore4,
    required this.totalDrivingScore,
    required this.violationModel,
  });
}
