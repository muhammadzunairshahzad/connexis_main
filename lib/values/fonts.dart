// font size according to iphone 5
class Fonts {
  final double _safeBlockHorizontal;
  double? six;
  double? nine;
  double? eleven;
  double? twelve;
  double? fourteen;
  double? sixteen;
  double? eighteen;

  Fonts(this._safeBlockHorizontal) {
    this.six = this._safeBlockHorizontal * 2.5; // 9.28
    this.nine = this._safeBlockHorizontal * 2.9; // 9.28
    this.eleven = this._safeBlockHorizontal * 3.3; // 12.6
    this.twelve = this._safeBlockHorizontal * 3.8; // 12.6
    this.fourteen = this._safeBlockHorizontal * 4.5; // 14.4
    this.sixteen = this._safeBlockHorizontal * 5; // 16
    this.eighteen = this._safeBlockHorizontal * 5.5; // 17.6
  }
}
