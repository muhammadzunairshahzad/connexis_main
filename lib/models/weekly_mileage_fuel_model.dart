import 'package:connexistechnologies/models/total_mileage_fuel_model.dart';
import 'package:connexistechnologies/models/week_mileage_fuel_model.dart';

class WeeklyMileageFuelModel {
  WeekMileageFuelModel weekMileageFuel1;
  WeekMileageFuelModel weekMileageFuel2;
  WeekMileageFuelModel weekMileageFuel3;
  WeekMileageFuelModel weekMileageFuel4;
  TotalMileageFuelModel totalMileageFuel;

  WeeklyMileageFuelModel({
    required this.weekMileageFuel1,
    required this.weekMileageFuel2,
    required this.weekMileageFuel3,
    required this.weekMileageFuel4,
    required this.totalMileageFuel,
  });
}
