import 'dart:async';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:connexistechnologies/models/basic_asset_list_model.dart';
import 'package:connexistechnologies/utilities/core/global_variable.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';

class SocketIoService {
  late IO.Socket socket;
  final SecureStorage _secureStorage = SecureStorage();
  static SocketIoService? _instance;
  StreamSubscription? echoSubscription;

  SocketIoService._();

  static SocketIoService get getInstance => _instance ??= SocketIoService._();

  factory SocketIoService() {
    return getInstance;
  }

  IO.Socket get socketInstance {
    if (socket == null) {
      throw Exception(
          "Socket instance is not initialized. Call `instance()` first.");
    }
    return socket;
  }

  StreamSubscription? get echoSubscriptionInstance => echoSubscription;

  Future<IO.Socket> instance() async {
    String token = await _secureStorage.readStore('token');
    socket = IO.io(
      GlobalVariable.socket,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setQuery({'auth': token})
          .enableForceNew()
          .build(),
    );

    _setupListeners();
    return socket;
  }

  void _setupListeners() {
    socket.onConnect((_) {
      print("Socket connected successfully.");
    });

    socket.onDisconnect((_) {
      print("Socket disconnected.");
    });

    socket.onError((data) {
      print("Socket error: $data");
    });

    socket.onReconnectError((data) {
      print("Reconnection error: $data");
    });

    socket.onReconnect((_) {
      print("Reconnected to the server.");
    });
    socket.on(GlobalVariable.socketChannelReceiver, (data) {
      print("Received data: $data");
      if (data is Map<String, dynamic>) {
        // You can process the data here as a Map
        // For example, if the data contains a list of assets:
        var assetsData =
            data['assets']; // Example of accessing the "assets" field
        if (assetsData is List) {
          // Process your list
          // Example: Handle the assets here
          print('Assets received: $assetsData');
        } else {
          print('Expected a list but received: $assetsData');
        }
      }
    });
  }

  Future<void> connectSync() async {
    if (socket.disconnected) {
      socket.connect();
    }
  }

  void listen() {
    socket.onConnect((_) {
      print("Socket is connected.");
    });
  }

  Stream<dynamic> listenToEvent({String? event}) {
    event ??= GlobalVariable.socketChannelReceiver;
    final controller = StreamController<dynamic>();
    socket.on(event, (data) {
      if (data is Map<String, dynamic>) {
        // If data is a map, you can process it accordingly.
        controller.add(data); // Add data to the stream controller
      } else {
        print("Unexpected data type: $data");
      }
    });
    return controller.stream;
  }

  Stream<dynamic> listenToEvent2({String? event}) {
    event ??= GlobalVariable.socketChannelReceiver;
    final controller = StreamController<dynamic>();
    socket.on(event, (data) {
      controller.add(data);
    });
    return controller.stream;
  }

  Future<void> emitAssets(List<BasicAssetListModel> assets,
      {String? clientId}) async {
    clientId ??= await _secureStorage.readStore('clientId');
    List<String> assetString = [];
    for (BasicAssetListModel asset in assets) {
      if (asset.assetId.isNotEmpty) {
        assetString.add('"${asset.assetId}"');
      }
    }
    final jsonData = {
      "id": clientId,
      "user_type": "customer",
      "vehicles": assetString,
    };
    socket.emit(GlobalVariable.socketChannel, jsonData);
  }

  Future<void> emitAssets2(List<BasicAssetListModel> assets,
      {String? clientId}) async {
    clientId ??= await _secureStorage.readStore('clientId');
    List<String> assetString = [];
    for (BasicAssetListModel asset in assets) {
      if (asset.assetId.isNotEmpty) {
        assetString.add('"${asset.assetId}"');
      }
    }
    List<String> jsonData = [
      '{"id": "$clientId", "user_type": "customer", "vehicles": $assetString}'
    ];
    socket.emit(GlobalVariable.socketChannel, jsonData);
  }

  Future<void> cancelEchoSubscription({String screen = ''}) async {
    print("Cancelling echo subscription for: $screen");
    await echoSubscription?.cancel();
    echoSubscription = null;
  }

  Future<void> clearInstance({required String screen}) async {
    print("Clearing socket instance for: $screen");
    socket.disconnect();
    socket.destroy();
    _instance = null;
  }
}
