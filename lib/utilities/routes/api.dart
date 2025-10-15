import 'base_url.dart';

class Api {
  static Map routes() {
    return {
      'promotion': '/client/mobile/promotion',
      'firebase_active_token': '/client/mobile/firebase-token/activate',
      'firebase_deactivate_token': '/client/mobile/firebase-token/deactivate',
      'login': '/client/auth/login',
      'logout': '/client/auth/logout',
      'check': '/auth/check',
      'forget_password': '/client/auth/forget_password',
      'verify_reset_password_code': '/client/auth/verify_reset_password_code',
      'update_password': '/client/auth/update_password',
      'all': '/client/mobile/vehicles/all',
      'asset_list': '/client/mobile/assets/list',
      'asset_detail': '/client/mobile/assets/view',
      'asset_summary': '/client/mobile/assets/summary',
      'basic_assets': '/client/mobile/basic/assets',
      'dashboard_latest_location': '/client/mobile/dashboard/latest-location',
      'dashboard_asset_status': '/client/mobile/dashboard/asset_status',
      'dashboard_weekly_driving_score':
          '/client/mobile/dashboard/asset-weekly-driving',
      'dashboard_weekly_mileage':
          '/client/mobile/dashboard/asset-weekly-mileage',
      'dashboard_weekly_consumption':
          '/client/mobile/dashboard/asset-weekly-consumption',
      'map_list_assets': '/client/mobile/map/list_assets',
      'map_current_location': '/client/mobile/map/current_location',
      'map_follow': '/client/mobile/map/follow',
      'genFuelTankReport': '/client/mobile/reports/gen_fuel_tank',
      'journeyReport': '/client/mobile/reports/journey',
      'movementReport': '/client/mobile/reports/movement',
      'idleReport': '/client/mobile/reports/idle',
      'stopReport': '/client/mobile/reports/stop',
      'distanceReport': '/client/mobile/reports/distance',
      'vehicleFuelTankReport': '/client/mobile/reports/vehicle_fuel_tank',
      'tracking-history': '/client/mobile/history/tracking-history',
      'profile_info': '/client/mobile/profile/info',
      'profile_update': '/client/mobile/profile/update',
      'notification_general_list':
          '/client/mobile/notifications/list?page=1&type=1',
      'notification_alert_list': '/client/mobile/notifications/list',
      'notification_seen': '/client/mobile/notifications/seen',
      'notification_unread_count': '/client/mobile/notifications/unread-count',
      'alert_notification': '/client/mobile/notifications/alert',
      'basic_groups': '/client/mobile/groups/list',
      'basic_assets_by_groups': '/client/mobile/groups',
      'basic_current_asset_by_groups':
          '/client/mobile/dashboard/latest-location',
      'track_group': '/client/mobile/groups',
    };
  }

  static String getUrl(key) {
    print("api key: $key");
    Map routes = Api.routes();
    print("api key2 :${BaseUrl.getUrl() + routes[key]}");
    return BaseUrl.getUrl() + routes[key];
  }
}
