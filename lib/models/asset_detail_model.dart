class AssetDetailModel {
  String _receivingDateTime = "";
  String _speed = "";
  String _satellite = "";
  String _address = "";
  String _gsmSignal = "";
  String _ignition = "";
  String _mainPower = "";
  String _fuelLevel = "";

  set receivingDateTime(String val) {
    this._receivingDateTime = val;
  }

  String get receivingDateTime {
    return _receivingDateTime;
  }

  set speed(String val) {
    this._speed = val;
  }

  String get speed {
    return _speed;
  }

  set satellite(String val) {
    this._satellite = val;
  }

  String get satellite {
    return _satellite;
  }

  set address(String val) {
    this._address = val;
  }

  String get address {
    return _address;
  }

  set gsmSignal(String val) {
    this._gsmSignal = val;
  }

  String get gsmSignal {
    return _gsmSignal;
  }

  set ignition(String val) {
    this._ignition = val;
  }

  String get ignition {
    return _ignition;
  }

  set mainPower(String val) {
    this._mainPower = val;
  }

  String get mainPower {
    return _mainPower;
  }

  set fuelLevel(String val) {
    this._fuelLevel = val;
  }

  String get fuelLevel {
    return _fuelLevel;
  }
}
