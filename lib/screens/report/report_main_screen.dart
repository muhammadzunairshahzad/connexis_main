import 'package:connexistechnologies/models/basic_asset_list_model.dart';
import 'package:connexistechnologies/partials/background_partial.dart';
import 'package:connexistechnologies/partials/footer_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/services/basic_listing_service.dart';
import 'package:connexistechnologies/services/report_service.dart';
import 'package:connexistechnologies/utilities/core/helper.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/values/reports.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_full_width_botton.dart';
import 'package:connexistechnologies/widgets/custom_selection_widget.dart';
import 'package:connexistechnologies/widgets/date_picker_widget.dart';
import 'package:connexistechnologies/widgets/time_picker_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

class ReportMainScreen extends StatefulWidget {
  static const id = '/report_main_screen';
  final String selectedAssetId;

  ReportMainScreen({required this.selectedAssetId});

  @override
  _ReportMainScreenState createState() => _ReportMainScreenState();
}

class _ReportMainScreenState extends State<ReportMainScreen> {
  final SecureStorage _secureStorage = SecureStorage();
  final BasicListingService _basicListingService = BasicListingService();
  final ReportService _reportService = ReportService();
  List<BasicAssetListModel> _basicAssetList = [
    BasicAssetListModel(assetId: '0', plateNo: 'Selection of Vehicle')
  ];
  late BasicAssetListModel _selectedBasicAsset;
  bool _isReportSelectionCollapsed = true;
  bool _isDurationSelectionCollapsed = true;
  String _selectedReport = "Select Report";
  String _selectedDurationTitle = "Select Duration";
  int _selectedDuration = 0;
  DateTime _selectedFromDate = DateTime.now();
  TimeOfDay _selectedFromTime = TimeOfDay(hour: 0, minute: 0);
  DateTime _selectedToDate = DateTime.now();
  TimeOfDay _selectedToTime = TimeOfDay(hour: 0, minute: 0);
  final GlobalKey<AppExpansionTileState> expansionTile1 = new GlobalKey();
  final GlobalKey<AppExpansionTileState> expansionTile2 = new GlobalKey();
  bool showAppBar = true;
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    _selectedBasicAsset = _basicAssetList[0];
    print("Basic1: ${_selectedBasicAsset}");
    super.initState();
    scrollController.addListener(() {
      if (scrollController.offset > 65) {
        setState(() {
          showAppBar = false;
        });
      } else {
        setState(() {
          showAppBar = true;
        });
      }
    });
    if (_selectedBasicAsset != "Selection of Vehicle") {
      _fetchData();
    }
  }

  Future<void> _fetchData() async {
    print("Basic: ${_selectedBasicAsset}");
    await _secureStorage.readStore('username');
    _basicAssetList.addAll(await _basicListingService.assets());
    setState(() {
      _basicAssetList = _basicAssetList;
    });

    if (_basicAssetList.length > 0) {
      _selectedBasicAsset = _basicAssetList
          .firstWhere((element) => element.assetId == widget.selectedAssetId);
    }
  }

  @override
  Widget build(BuildContext context) {
    _reportService.context = context;
    _basicListingService.context = context;
    return BaseWidget(builder: (context, SizingInformation sizingInformation) {
      return Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: Stack(
            children: [
              BackgroundPartial(
                sizingInformation: sizingInformation,
              ),
              Column(
                children: [
                  HeaderPartial(
                    sizingInformation: sizingInformation,
                    activeReportButton: true,
                    showAppBar: showAppBar,
                  ),
                  _bodyContainer(sizingInformation),
                ],
              ),
              // if (_isReportSelectionCollapsed && _isDurationSelectionCollapsed)
              Align(
                alignment: Alignment.bottomCenter,
                child: FooterPartial(
                  sizingInformation: sizingInformation,
                  homeActive: true,
                  profileActive: false,
                  supportActive: false,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _bodyContainer(SizingInformation sizingInformation) {
    return Expanded(
        child: SingleChildScrollView(
      controller: scrollController,
      child: Column(
        children: [
          _assetDropDown(sizingInformation),
          _bodyContent(sizingInformation),
          SizedBox(
            height: 200,
          ),
          // if (!_isReportSelectionCollapsed || !_isDurationSelectionCollapsed)
          //   FooterPartial(
          //     sizingInformation: sizingInformation,
          //   ),
        ],
      ),
    ));
  }

  Widget _bodyContent(SizingInformation sizingInformation) {
    return Container(
      color: AppColors.dullWhite,
      padding: EdgeInsets.symmetric(
        horizontal: sizingInformation.safeBlockHorizontal * 7,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _reportSelection(sizingInformation),
          SizedBox(
            height: sizingInformation.safeBlockVertical * 2,
          ),
          _durationSelection(sizingInformation),
          SizedBox(
            height: sizingInformation.safeBlockVertical * 2,
          ),
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(6)),
            child: CustomFullWidthButton(
              sizingInformation: sizingInformation,
              text: 'Submit',
              onPressed: () {
                if (_selectedDuration == ReportConstant.custom &&
                    (_selectedToDate == null)) {
                  Helper.showErrorAlert(context,
                      title: 'Error',
                      content: 'Check custom date fields', onPressed: () {
                    Navigator.pop(context);
                  });
                  return null;
                }

                _reportService.generateReport(
                  _selectedBasicAsset.assetId,
                  _selectedReport,
                  _selectedDuration,
                  fromDate: DateTime(
                    _selectedFromDate.year,
                    _selectedFromDate.month,
                    _selectedFromDate.day,
                    _selectedFromTime.hour,
                    _selectedFromTime.minute,
                  ),
                  toDate: DateTime(
                    _selectedToDate.year,
                    _selectedToDate.month,
                    _selectedToDate.day,
                    _selectedToTime.hour,
                    _selectedToTime.minute,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _assetDropDown(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      verticalMargin: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Container(
              height: sizingInformation.safeBlockHorizontal * 11,
              child: Theme(
                data: Theme.of(context).copyWith(
                  primaryColor: AppColors.dullBlack,
                  focusColor: AppColors.dullBlack,
                ),
                child: DropdownSearch<BasicAssetListModel>(
                  items: _basicAssetList,
                  itemAsString: (BasicAssetListModel? search) =>
                      search.toString(),
                  compareFn: (item1, item2) => item1.assetId == item2.assetId,
                  popupProps: PopupProps.menu(
                    showSelectedItems: true,
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        labelText: 'Search Vehicle',
                        hintText: 'Type to search...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    itemBuilder:
                        (context, BasicAssetListModel item, bool isSelected) {
                      return ListTile(
                        title: Text(
                          item.plateNo!,
                          style: TextStyle(
                            color: AppColors.black,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'CeraPro Regular',
                            fontSize:
                                sizingInformation.safeBlockHorizontal * 3.7,
                          ),
                        ),
                      );
                    },
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "${_selectedBasicAsset}",
                        hintStyle: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 4,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'CeraPro Regular',
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(right: 20.0),
                          child: Icon(
                            Icons.search,
                            color: AppColors.primary,
                            size: sizingInformation.fonts.fourteen,
                          ),
                        )),
                  ),
                  onChanged: (BasicAssetListModel? newValue) {
                    setState(() {
                      _selectedBasicAsset = newValue!;
                    });
                  },
                ),
              ),
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 1,
            ),
          ],
        ),
      ),
    );
  }

  Widget _reportSelection(SizingInformation sizingInformation) {
    List<String> _reports = Helper.reports();
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primary,
            AppColors.primary,
            _isReportSelectionCollapsed ? AppColors.primary : AppColors.white,
          ],
        ),
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 11),
        child: AppExpansionTile(
          key: expansionTile1,
          initiallyExpanded: false,
          title: Text(
            _selectedReport ?? 'Select Report',
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'CeraPro Regular',
              fontSize: sizingInformation.safeBlockHorizontal * 4,
            ),
          ),
          trailing: Icon(
            _isReportSelectionCollapsed
                ? Icons.keyboard_arrow_down
                : Icons.keyboard_arrow_up,
            color: AppColors.dullWhite,
            size: sizingInformation.safeBlockHorizontal * 6,
          ),
          onExpansionChanged: (value) =>
              setState(() => _isReportSelectionCollapsed = !value),
          children: [
            for (String report in _reports)
              CustomSelectionWidget(
                sizingInformation: sizingInformation,
                title: report,
                onPressed: () => setState(() {
                  _selectedReport = report;
                  expansionTile1.currentState?.collapse();
                }),
                selectedItem: _selectedReport,
                isFirst: report == _reports[0] ? true : false,
                isLast: report == _reports[_reports.length - 1] ? true : false,
              ),
          ],
        ),
      ),
    );
  }

  Widget _durationSelection(SizingInformation sizingInformation) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.info2,
            AppColors.info2,
            _isDurationSelectionCollapsed ? AppColors.info : AppColors.white,
          ],
        ),
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 11),
        child: AppExpansionTile(
          key: expansionTile2,
          title: Text(
            _selectedDurationTitle ?? 'Select Duration',
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'CeraPro Regular',
              fontSize: sizingInformation.safeBlockHorizontal * 4,
            ),
          ),
          onExpansionChanged: (value) =>
              setState(() => _isDurationSelectionCollapsed = !value),
          trailing: Icon(
            _isReportSelectionCollapsed
                ? Icons.keyboard_arrow_down
                : Icons.keyboard_arrow_up,
            color: AppColors.dullWhite,
            size: sizingInformation.safeBlockHorizontal * 6,
          ),
          children: [
            CustomSelectionWidget(
              sizingInformation: sizingInformation,
              id: 1,
              title: 'Today',
              onPressed: () => setState(() {
                _selectedDuration = ReportConstant.today;
                _selectedDurationTitle = 'Today';
                _selectedFromDate = DateTime.now();
                _selectedToDate = DateTime.now();
                expansionTile2.currentState?.collapse();
              }),
              selectedItem: _selectedDuration,
              isFirst: true,
            ),
            CustomSelectionWidget(
              sizingInformation: sizingInformation,
              title: 'Yesterday',
              id: 2,
              onPressed: () => setState(() {
                _selectedDuration = ReportConstant.yesterday;
                _selectedDurationTitle = 'Yesterday';
                _selectedFromDate = DateTime.now();
                _selectedToDate = DateTime.now();
                expansionTile2.currentState?.collapse();
              }),
              selectedItem: _selectedDuration,
            ),
            CustomSelectionWidget(
              sizingInformation: sizingInformation,
              title: 'Custom (Max 07 Days at a Time)',
              id: 3,
              onPressed: () => setState(
                () {
                  _selectedDuration = ReportConstant.custom;
                  DateTime now = DateTime.now();
                  _selectedFromDate =
                      DateTime(now.year, now.month, now.day, 0, 0, 0);
                  _selectedToDate = DateTime(now.year, now.month, now.day,
                      now.hour, now.minute, now.second);
                  _selectedFromTime = TimeOfDay(hour: 00, minute: 00);
                  _selectedToTime =
                      TimeOfDay(hour: now.hour, minute: now.minute);
                  _selectedDurationTitle = 'Custom';
                },
              ),
              selectedItem: _selectedDuration,
              isLast: true,
            ),
            if (_selectedDuration == ReportConstant.custom)
              CustomDatePicker(
                sizingInformation: sizingInformation,
                labelText: "From Date",
                firstDate: DateTime(2000, 1, 1),
                lastDate: DateTime.now().add(Duration(hours: 1)),
                initialDate: DateTime.now(),
                onDateChanged: (selectedFromDate) async {
                  setState(() {
                    DateTime now = DateTime.now();
                    _selectedToDate = DateTime.now();
                    _selectedToTime =
                        TimeOfDay(hour: now.hour, minute: now.minute);
                    _selectedFromDate = DateTime(
                      selectedFromDate.year,
                      selectedFromDate.month,
                      selectedFromDate.day,
                      0,
                      0,
                      0,
                    );
                    _selectedFromTime = TimeOfDay(hour: 00, minute: 00);

                    // Automatically update To Date to the same day with end time (23:59:59)
                    // _selectedToDate = DateTime(
                    //   selectedFromDate.year,
                    //   selectedFromDate.month,
                    //   selectedFromDate.day,
                    //   23,
                    //   59,
                    //   59,
                    // );
                  });

                  // setState(() {
                  //   _selectedFromDate = DateTime.now();
                  //   _selectedToDate = DateTime.now();
                  // });
                  // await Future.delayed(Duration(milliseconds: 100));
                  // setState(() {
                  //   _selectedFromDate = selectedDate;
                  //   _selectedToDate = selectedDate;
                  // });
                },
              ),
            // if (_selectedDuration == ReportConstant.custom)
            //   CustomTimePicker(
            //     sizingInformation: sizingInformation,
            //     initialTime: _selectedFromTime,
            //     onTimeChanged: (value) {
            //       _selectedFromTime = value;
            //     },
            //   ),
            if (_selectedDuration == ReportConstant.custom)
              CustomDatePicker(
                sizingInformation: sizingInformation,
                labelText: "To Date",
                firstDate: _selectedFromDate,
                lastDate: _selectedFromDate
                            .add(Duration(days: 7))
                            .compareTo(DateTime.now()) >
                        0
                    ? DateTime.now().add(Duration(seconds: 5))
                    : _selectedFromDate.add(Duration(days: 6)),
                initialDate: _selectedToDate,
                onDateChanged: (selectedToDate) {
                  setState(() {
                    // Ensure time is set to end of the day (23:59:59)
                    _selectedToDate = DateTime(
                      selectedToDate.year,
                      selectedToDate.month,
                      selectedToDate.day,
                      23,
                      59,
                      59,
                    );
                    _selectedToTime = TimeOfDay(hour: 23, minute: 59);

                    // Collapse expansion tile if used
                    expansionTile2.currentState?.collapse();
                  });
                  // _selectedToDate = selectedDate;
                  // setState(() {
                  //   expansionTile2.currentState?.collapse();
                  // });
                },
              ),
            // if (_selectedDuration == ReportConstant.custom)
            //   CustomTimePicker(
            //     sizingInformation: sizingInformation,
            //     initialTime: _selectedToTime,
            //     onTimeChanged: (value) {
            //       _selectedToTime = value;
            //     },
            //   ),
          ],
        ),
      ),
    );
  }
}

const Duration _kExpand = const Duration(milliseconds: 400);

class AppExpansionTile extends StatefulWidget {
  const AppExpansionTile({
    Key? key,
    this.leading,
    required this.title,
    this.backgroundColor,
    required this.onExpansionChanged,
    this.children = const <Widget>[],
    required this.trailing,
    this.initiallyExpanded = false,
  }) : super(key: key);

  final Widget? leading;
  final Widget title;
  final ValueChanged<bool> onExpansionChanged;
  final List<Widget> children;
  final Color? backgroundColor;
  final Widget trailing;
  final bool initiallyExpanded;

  @override
  AppExpansionTileState createState() => new AppExpansionTileState();
}

class AppExpansionTileState extends State<AppExpansionTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late CurvedAnimation _easeOutAnimation;
  late CurvedAnimation _easeInAnimation;
  late ColorTween _borderColor;
  late ColorTween _headerColor;
  late ColorTween _iconColor;
  late ColorTween _backgroundColor;
  late Animation<double> _iconTurns;

  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = new AnimationController(duration: _kExpand, vsync: this);
    _easeOutAnimation =
        new CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _easeInAnimation =
        new CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _borderColor = new ColorTween();
    _headerColor = new ColorTween();
    _iconColor = new ColorTween();
    _iconTurns =
        new Tween<double>(begin: 0.0, end: 0.5).animate(_easeInAnimation);
    _backgroundColor = new ColorTween();

    _isExpanded =
        PageStorage.of(context).readState(context) ?? widget.initiallyExpanded;
    if (_isExpanded) _controller.value = 1.0;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void expand() {
    _setExpanded(true);
  }

  void collapse() {
    _setExpanded(false);
  }

  void toggle() {
    _setExpanded(!_isExpanded);
  }

  void _setExpanded(bool isExpanded) {
    if (_isExpanded != isExpanded) {
      setState(() {
        _isExpanded = isExpanded;
        if (_isExpanded)
          _controller.forward();
        else
          _controller.reverse().then<void>((value) {
            setState(() {
              // Rebuild without widget.children.
            });
          });
        PageStorage.of(context).writeState(context, _isExpanded);
      });
      widget.onExpansionChanged(_isExpanded);
    }
  }

  Widget _buildChildren(BuildContext context, Widget? child) {
    final Color borderSideColor =
        _borderColor.evaluate(_easeOutAnimation) ?? Colors.transparent;
    final Color? titleColor = _headerColor.evaluate(_easeInAnimation);

    return new Container(
      decoration: new BoxDecoration(
          color: _backgroundColor.evaluate(_easeOutAnimation) ??
              Colors.transparent,
          border: new Border(
            top: new BorderSide(color: borderSideColor),
            bottom: new BorderSide(color: borderSideColor),
          )),
      child: new Column(
        children: <Widget>[
          IconTheme.merge(
            data:
                new IconThemeData(color: _iconColor.evaluate(_easeInAnimation)),
            child: SizedBox(
              height: 52,
              child: new ListTile(
                onTap: toggle,
                leading: widget.leading,
                title: new DefaultTextStyle(
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium!
                      .copyWith(color: titleColor),
                  child: widget.title,
                ),
                trailing: widget.trailing ??
                    new RotationTransition(
                      turns: _iconTurns,
                      child: const Icon(Icons.expand_more),
                    ),
              ),
            ),
          ),
          new ClipRect(
            child: new Align(
              heightFactor: _easeInAnimation.value,
              child: child,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    _borderColor.end = theme.dividerColor;
    _headerColor
      ..begin = theme.textTheme.titleMedium?.color
      ..end = theme.colorScheme.secondary;
    _iconColor
      ..begin = theme.unselectedWidgetColor
      ..end = theme.colorScheme.secondary;
    _backgroundColor.end = widget.backgroundColor;

    final bool closed = !_isExpanded && _controller.isDismissed;
    return new AnimatedBuilder(
      animation: _controller.view,
      builder: _buildChildren,
      child: closed ? null : new Column(children: widget.children),
    );
  }
}
