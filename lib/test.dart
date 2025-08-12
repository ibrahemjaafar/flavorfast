// import 'package:flutter/cupertino.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CupertinoWidgetsDemo extends StatefulWidget {
  @override
  _CupertinoWidgetsDemoState createState() => _CupertinoWidgetsDemoState();
}

class _CupertinoWidgetsDemoState extends State<CupertinoWidgetsDemo> {
  bool switchValue = false;
  double sliderValue = 50.0;
  int selectedSegment = 0;
  DateTime selectedDate = DateTime.now();
  String selectedItem = 'Apple';
  
  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Cupertino Widgets Demo',
      theme: CupertinoThemeData(
        primaryColor: CupertinoColors.systemBlue,
        brightness: Brightness.light,
      ),
      home: CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          items: [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person),
              label: 'Profile',
            ),
          ],
        ),
        tabBuilder: (context, index) {
          if (index == 0) {
            return CupertinoTabView(
              builder: (context) => _buildHomeTab(),
            );
          } else if (index == 1) {
            return CupertinoTabView(
              builder: (context) => _buildSearchTab(),
            );
          } else {
            return CupertinoTabView(
              builder: (context) => _buildProfileTab(),
            );
          }
        },
      ),
    );
  }
  
  Widget _buildHomeTab() {
    return CupertinoPageScaffold(
      // CUPERTINO WIDGET 1: Navigation Bar (like AppBar)
      navigationBar: CupertinoNavigationBar(
        middle: Text('Cupertino Demo'),
        backgroundColor: CupertinoColors.systemBackground,
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Icon(CupertinoIcons.add),
          onPressed: () {
            _showCupertinoDialog(context, 'Add button pressed!');
          },
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // CUPERTINO WIDGET 2: Buttons
              Text(
              'Cupertino Buttons',
              style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
            ),
            SizedBox(height: 15),
              
              // Filled Button
              CupertinoButton.filled(
                child: Text('Filled Button'),
                onPressed: () {
                  _showCupertinoDialog(context, 'Filled button pressed!');
                },
              ),
              SizedBox(height: 10),
              
              // Regular Button
              CupertinoButton(
                color: CupertinoColors.systemBlue,
                child: Text('Blue Button'),
                onPressed: () {
                  _showCupertinoDialog(context, 'Blue button pressed!');
                },
              ),
              SizedBox(height: 10),
              
              // Borderless Button
              CupertinoButton(
                child: Text('Borderless Button'),
                onPressed: () {
                  _showCupertinoDialog(context, 'Borderless button pressed!');
                },
              ),
              
              SizedBox(height: 30),
              
              // CUPERTINO WIDGET 3: Form Elements
              Text(
                'Form Elements',
                style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
              ),
              SizedBox(height: 15),
              
              // Text Field
              CupertinoTextField(
                placeholder: 'Enter your name',
                prefix: Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Icon(CupertinoIcons.person, color: CupertinoColors.systemGrey),
                ),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBackground,
                  border: Border.all(color: CupertinoColors.systemGrey4),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              SizedBox(height: 15),
              
              // Search Field
              CupertinoSearchTextField(
                placeholder: 'Search...',
                onChanged: (value) {
                  print('Searching for: $value');
                },
              ),
              SizedBox(height: 20),
              
              // Switch
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBackground,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: CupertinoColors.systemGrey4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Enable Notifications',
                      style: TextStyle(fontSize: 16),
                    ),
                    CupertinoSwitch(
                      value: switchValue,
                      onChanged: (bool value) {
                        setState(() {
                          switchValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              
              // Slider
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBackground,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: CupertinoColors.systemGrey4),
                ),
                child: Column(
                  children: [
                    Text(
                      'Volume: ${sliderValue.round()}%',
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 10),
                    CupertinoSlider(
                      value: sliderValue,
                      min: 0,
                      max: 100,
                      onChanged: (double value) {
                        setState(() {
                          sliderValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              
              // CUPERTINO WIDGET 4: Segmented Control
              Text(
                'Segmented Control',
                style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
              ),
              SizedBox(height: 15),
              
              CupertinoSegmentedControl<int>(
                children: {
                  0: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text('First'),
                  ),
                  1: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text('Second'),
                  ),
                  2: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text('Third'),
                  ),
                },
                groupValue: selectedSegment,
                onValueChanged: (int value) {
                  setState(() {
                    selectedSegment = value;
                  });
                },
              ),
              SizedBox(height: 10),
              
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemGrey6,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Selected: ${['First', 'Second', 'Third'][selectedSegment]}',
                  textAlign: TextAlign.center,
                ),
              ),
              
              SizedBox(height: 30),
              
              // CUPERTINO WIDGET 5: List Section
              Text(
                'List Section',
                style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
              ),
              SizedBox(height: 15),
              
              CupertinoListSection(
                header: Text('SETTINGS'),
                children: [
                  CupertinoListTile(
                    leading: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemBlue,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        CupertinoIcons.person,
                        color: CupertinoColors.white,
                        size: 20,
                      ),
                    ),
                    title: Text('Account'),
                    trailing: CupertinoListTileChevron(),
                    onTap: () {
                      _showCupertinoDialog(context, 'Account tapped!');
                    },
                  ),
                  CupertinoListTile(
                    leading: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGreen,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        CupertinoIcons.settings,
                        color: CupertinoColors.white,
                        size: 20,
                      ),
                    ),
                    title: Text('Preferences'),
                    trailing: CupertinoListTileChevron(),
                    onTap: () {
                      _showCupertinoDialog(context, 'Preferences tapped!');
                    },
                  ),
                  CupertinoListTile(
                    leading: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemRed,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        CupertinoIcons.lock,
                        color: CupertinoColors.white,
                        size: 20,
                      ),
                    ),
                    title: Text('Privacy'),
                    trailing: CupertinoListTileChevron(),
                    onTap: () {
                      _showCupertinoDialog(context, 'Privacy tapped!');
                    },
                  ),
                ],
              ),
              
              SizedBox(height: 30),
              
              // CUPERTINO WIDGET 6: Action Buttons
              Text(
                'Action Buttons',
                style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
              ),
              SizedBox(height: 15),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CupertinoButton(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.heart),
                        SizedBox(height: 4),
                        Text('Like'),
                      ],
                    ),
                    onPressed: () {
                      _showCupertinoDialog(context, 'Liked!');
                    },
                  ),
                  CupertinoButton(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.share),
                        SizedBox(height: 4),
                        Text('Share'),
                      ],
                    ),
                    onPressed: () {
                      _showCupertinoActionSheet(context);
                    },
                  ),
                  CupertinoButton(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.bookmark),
                        SizedBox(height: 4),
                        Text('Save'),
                      ],
                    ),
                    onPressed: () {
                      _showCupertinoDialog(context, 'Saved!');
                    },
                  ),
                ],
              ),
              
              SizedBox(height: 30),
              
              // Date Picker Button
              CupertinoButton.filled(
                child: Text('Pick Date'),
                onPressed: () {
                  _showDatePicker(context);
                },
              ),
              SizedBox(height: 10),
              
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemGrey6,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Selected Date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                  textAlign: TextAlign.center,
                ),
              ),
              
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildSearchTab() {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Search'),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              CupertinoSearchTextField(
                placeholder: 'Search for anything...',
              ),
              SizedBox(height: 20),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        CupertinoIcons.search,
                        size: 64,
                        color: CupertinoColors.systemGrey,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Start typing to search',
                        style: TextStyle(
                          color: CupertinoColors.systemGrey,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildProfileTab() {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Profile'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Text('Edit'),
          onPressed: () {
            _showCupertinoDialog(context, 'Edit profile!');
          },
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30),
              
              // Profile Picture
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: CupertinoColors.systemBlue,
                ),
                child: Icon(
                  CupertinoIcons.person_fill,
                  size: 60,
                  color: CupertinoColors.white,
                ),
              ),
              SizedBox(height: 16),
              
              Text(
                'John Doe',
                style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
              ),
              SizedBox(height: 4),
              Text(
                'iOS Developer',
                style: TextStyle(
                  color: CupertinoColors.systemGrey,
                  fontSize: 16,
                ),
              ),
              
              SizedBox(height: 30),
              
              // Profile Options
              CupertinoListSection(
                children: [
                  CupertinoListTile(
                    leading: Icon(CupertinoIcons.person_crop_circle),
                    title: Text('Edit Profile'),
                    trailing: CupertinoListTileChevron(),
                  ),
                  CupertinoListTile(
                    leading: Icon(CupertinoIcons.bell),
                    title: Text('Notifications'),
                    trailing: CupertinoListTileChevron(),
                  ),
                  CupertinoListTile(
                    leading: Icon(CupertinoIcons.lock),
                    title: Text('Privacy'),
                    trailing: CupertinoListTileChevron(),
                  ),
                  CupertinoListTile(
                    leading: Icon(CupertinoIcons.info),
                    title: Text('About'),
                    trailing: CupertinoListTileChevron(),
                  ),
                ],
              ),
              
              SizedBox(height: 20),
              
              CupertinoButton(
                child: Text(
                  'Sign Out',
                  style: TextStyle(color: CupertinoColors.systemRed),
                ),
                onPressed: () {
                  _showCupertinoDialog(context, 'Sign out tapped!');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  void _showCupertinoDialog(BuildContext context, String message) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text('Action'),
          content: Text(message),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
  
  void _showCupertinoActionSheet(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return CupertinoActionSheet(
          title: Text('Share Options'),
          message: Text('Choose how to share'),
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                _showCupertinoDialog(context, 'Shared via Messages!');
              },
              child: Text('Messages'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                _showCupertinoDialog(context, 'Shared via Mail!');
              },
              child: Text('Mail'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                _showCupertinoDialog(context, 'Copied to clipboard!');
              },
              child: Text('Copy Link'),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context),
            isDefaultAction: true,
            child: Text('Cancel'),
          ),
        );
      },
    );
  }
  
  void _showDatePicker(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          color: CupertinoColors.systemBackground,
          child: CupertinoDatePicker(
            mode: CupertinoDatePickerMode.date,
            initialDateTime: selectedDate,
            onDateTimeChanged: (DateTime newDate) {
              setState(() {
                selectedDate = newDate;
              });
            },
          ),
        );
      },
    );
  }
}

// BONUS: Custom Cupertino Card
class CupertinoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  
  const CupertinoCard({
    Key? key,
    required this.child,
    this.padding,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor ?? CupertinoColors.systemBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: CupertinoColors.systemGrey4,
          width: 0.5,
        ),
      ),
      child: child,
    );
  }
}