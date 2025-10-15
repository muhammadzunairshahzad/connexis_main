class WeekDrivingScoreModel {
  bool? loading;
  num? weekAvgRating;
  String? weekStartDay;
  String? weekEndDay;
  String? weekMonth;
  num? overSpeeding;
  num? idleScore;
  num? brakingScore;
  num? corneringScore;
  num? accelerationScore;

  WeekDrivingScoreModel(
      {this.weekAvgRating,
      this.weekStartDay,
      this.weekEndDay,
      this.weekMonth,
      this.overSpeeding,
      this.idleScore,
      this.brakingScore,
      this.corneringScore,
      this.accelerationScore});

  factory WeekDrivingScoreModel.fromDynamicData(dynamic data) {
    return WeekDrivingScoreModel(
        weekAvgRating: data['weekAvgRating'] ?? 0,
        weekStartDay: data['weekStartDay'] ?? "N/A",
        weekEndDay: data['weekEndDay'] ?? "N/A",
        weekMonth: data['weekMonth'] ?? "N/A",
        overSpeeding: data['overSpeeding'] ?? 0,
        idleScore: data['idleScore'] ?? 0,
        brakingScore: data['brakingScore'] ?? 0,
        corneringScore: data['corneringScore'] ?? 0,
        accelerationScore: data['accelerationScore'] ?? 0);
  }
}
