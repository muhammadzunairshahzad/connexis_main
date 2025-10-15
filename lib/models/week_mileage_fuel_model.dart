class WeekMileageFuelModel {
  num? totalWeekDistance;
  num? totalWeekFuelConsumption;
  num? weekAvgDistance;
  num? weekAvgFuelConsumption;
  String? weekStartDay;
  String? weekEndDay;
  String? weekMonth;
  bool? loading;

  WeekMileageFuelModel({
    this.totalWeekDistance,
    this.weekAvgDistance,
    this.weekStartDay,
    this.weekEndDay,
    this.weekMonth,
    this.totalWeekFuelConsumption,
    this.weekAvgFuelConsumption,
  });

  factory WeekMileageFuelModel.fromDynamicData(dynamic data) {
    return WeekMileageFuelModel(
        totalWeekDistance: data['totalWeekDistance'] ?? 0,
        weekAvgDistance: data['weekAvgDistance'] ?? 0,
        weekStartDay: data['weekStartDay'] ?? null,
        weekEndDay: data['weekEndDay'] ?? null,
        weekMonth: data['weekMonth'] ?? null,
        totalWeekFuelConsumption: data['totalWeekFuelConsumption'] ?? 0,
        weekAvgFuelConsumption: data['weekAvgFuelConsumption'] ?? 0);
  }
}
